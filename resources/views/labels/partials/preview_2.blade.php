<table align="center" style="border-spacing: {{$barcode_details->col_distance * 1}}in {{$barcode_details->row_distance * 1}}in; overflow: hidden !important;">
@foreach($page_products as $page_product)

    @if($loop->index % $barcode_details->stickers_in_one_row == 0)
        <tr>
    @endif

        <td align="center" valign="center">
            <div style="
                overflow: hidden !important;
                display: flex; 
                flex-direction: column;
                align-items: center;
                justify-content: space-between;
                width: {{$barcode_details->width * 1}}in; 
                height: {{$barcode_details->height * 1}}in; 
                padding: 0.03in 0.05in;
                box-sizing: border-box;
            ">
                <div style="width: 100%; text-align: center; flex-shrink: 0;">

                    {{-- Business Name --}}
                    @if(!empty($print['business_name']))
                        <div style="
                            display: block !important;
                            font-size: {{max($print['business_name_size'] - 3, 7)}}px;
                            font-weight: bold;
                            line-height: 1;
                            margin-bottom: 1px;
                            text-transform: uppercase;
                            font-family: 'Arial', 'Helvetica', sans-serif;
                            word-wrap: break-word;
                            overflow-wrap: break-word;
                            max-width: 100%;
                            white-space: normal;
                        ">
                            {{ mb_strtoupper($business_name, 'UTF-8') }}
                        </div>
                    @endif

                    {{-- Product Name --}}
                    @if(!empty($print['name']))
                        <div style="
                            display: block !important; 
                            font-size: {{max($print['name_size'] - 2, 6)}}px;
                            line-height: 1.1;
                            margin-bottom: 1px;
                            word-wrap: break-word;
                            overflow-wrap: break-word;
                            max-width: 100%;
                        ">
                            {{$page_product->product_actual_name}}

                            @if(!empty($print['lot_number']) && !empty($page_product->lot_number))
                                <span style="font-size: {{max(8, 6)}}px">
                                     ({{$page_product->lot_number}})
                                </span>
                            @endif
                        </div>
                    @endif

                    {{-- Variation --}}
                    @if(!empty($print['variations']) && $page_product->is_dummy != 1)
                        <div style="
                            display: block !important; 
                            font-size: {{max($print['variations_size'] - 2, 6)}}px;
                            line-height: 1.1;
                            margin-bottom: 1px;
                        ">
                            {{$page_product->product_variation_name}}:<b>{{$page_product->variation_name}}</b>
                        </div>
                    @endif

                    {{-- Custom fields --}}
                    @php
                        $custom_labels = json_decode(session('business.custom_labels'), true);
                        $product_custom_fields = !empty($custom_labels['product']) ? $custom_labels['product'] : [];
                    @endphp

                    @foreach($product_custom_fields as $index => $cf)
                        @php
                            $field_name = 'product_custom_field' . $loop->iteration;
                        @endphp
                        @if(!empty($cf) && !empty($page_product->$field_name ) && !empty($print[$field_name]))
                            <div style="font-size: {{ max($print[$field_name . '_size'] - 2, 6) }}px; line-height: 1.1; margin-bottom: 1px;">
                                <b>{{ $cf }}:</b> {{ $page_product->$field_name }}
                            </div>
                        @endif
                    @endforeach

                </div>

                <div style="width: 100%; text-align: center; flex-shrink: 0;">
                    {{-- Price --}}
                    @if(!empty($print['price']))
                        <div style="
                            font-size: {{max($print['price_size'] - 1, 8)}}px;
                            line-height: 1.2;
                            margin: 2px 0;
                            font-weight: bold;
                        ">
                            Prix: {{session('currency')['symbol'] ?? ''}}@if($print['price_type'] == 'inclusive'){{@num_format($page_product->sell_price_inc_tax)}}@else{{@num_format($page_product->default_sell_price)}}@endif
                        </div>
                    @endif

                    {{-- Packing Date --}}
                    @if(!empty($print['packing_date']) && !empty($page_product->packing_date))
                        <div style="
                            font-size: {{max($print['packing_date_size'] - 2, 6)}}px; 
                            line-height: 1.1;
                            margin-bottom: 1px;
                        ">
                            <b>Date d'emballage:</b> {{$page_product->packing_date}}
                        </div>
                    @endif

                    {{-- Expiry Date --}}
                    @if(!empty($print['exp_date']) && !empty($page_product->exp_date))
                        <div style="
                            font-size: {{max($print['exp_date_size'] - 2, 6)}}px; 
                            line-height: 1.1;
                            margin-bottom: 2px;
                        ">
                            <b>@lang('product.exp_date'):</b> {{$page_product->exp_date}}
                        </div>
                    @endif

                    {{-- Barcode --}}
                    @php
                        // Nettoyage strict du SKU
                        $barcode_value = $page_product->sub_sku ?? '';
                        $barcode_value = preg_replace('/\s+/', '', $barcode_value);
                        $barcode_value = preg_replace('/[^A-Za-z0-9\-]/', '', $barcode_value);

                        // Nettoyage du type de code-barres
                        $type_raw = strtoupper(trim($page_product->barcode_type ?? ''));
                        $numeric_only_types = ['EAN13', 'EAN8', 'UPCA', 'UPCE'];
                        $is_numeric = preg_match('/^\d+$/', $barcode_value);

                        if ($is_numeric && in_array($type_raw, $numeric_only_types)) {
                            $barcode_type = $type_raw;
                        } else {
                            $barcode_type = 'C128';
                            if (empty($barcode_value)) {
                                $barcode_value = 'NO-CODE';
                            }
                        }
                    @endphp

                    <div style="margin-top: 1px;">
                        <img style="
                            max-width: 95% !important;
                            height: {{$barcode_details->height*0.18}}in !important; 
                            display: block;
                            margin: 0 auto;
                        "
                            src="data:image/png;base64,{{ DNS1D::getBarcodePNG($barcode_value, $barcode_type, 1, 22, [0,0,0], false) }}"
                            alt="Barcode">
                        <div style="font-size: 7px !important; margin-top: 1px; line-height: 1;">
                            {{ $barcode_value }}
                        </div>
                    </div>
                </div>

            </div>
        </td>

    @if($loop->iteration % $barcode_details->stickers_in_one_row == 0)
        </tr>
    @endif
@endforeach
</table>

<style type="text/css">
    td {
        border: 1px dotted lightgray;
        padding: 0;
        vertical-align: middle;
    }
    
    @media print {
        table {
            page-break-after: always;
        }
        
        @page {
            size: {{$paper_width}}in {{$paper_height}}in;
            margin-top: {{$margin_top}}in !important;
            margin-bottom: {{$margin_top}}in !important;
            margin-left: {{$margin_left}}in !important;
            margin-right: {{$margin_left}}in !important;
        }
        
        * {
            -webkit-print-color-adjust: exact !important;
            print-color-adjust: exact !important;
        }
    }
</style>