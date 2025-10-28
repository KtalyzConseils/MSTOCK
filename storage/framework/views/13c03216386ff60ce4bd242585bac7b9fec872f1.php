<table align="center" style="border-spacing: <?php echo e($barcode_details->col_distance * 1, false); ?>in <?php echo e($barcode_details->row_distance * 1, false); ?>in; overflow: hidden !important;">
<?php $__currentLoopData = $page_products; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $page_product): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>

    <?php if($loop->index % $barcode_details->stickers_in_one_row == 0): ?>
        <tr>
    <?php endif; ?>

        <td align="center" valign="center">
            <div style="
                overflow: hidden !important;
                display: flex; 
                flex-direction: column;
                align-items: center;
                justify-content: space-between;
                width: <?php echo e($barcode_details->width * 1, false); ?>in; 
                height: <?php echo e($barcode_details->height * 1, false); ?>in; 
                padding: 0.03in 0.05in;
                box-sizing: border-box;
            ">
                <div style="width: 100%; text-align: center; flex-shrink: 0;">

                    
                    <?php if(!empty($print['business_name'])): ?>
                        <div style="
                            display: block !important;
                            font-size: <?php echo e(max($print['business_name_size'] - 3, 7), false); ?>px;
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
                            <?php echo e(mb_strtoupper($business_name, 'UTF-8'), false); ?>

                        </div>
                    <?php endif; ?>

                    
                    <?php if(!empty($print['name'])): ?>
                        <div style="
                            display: block !important; 
                            font-size: <?php echo e(max($print['name_size'] - 2, 6), false); ?>px;
                            line-height: 1.1;
                            margin-bottom: 1px;
                            word-wrap: break-word;
                            overflow-wrap: break-word;
                            max-width: 100%;
                        ">
                            <?php echo e($page_product->product_actual_name, false); ?>


                            <?php if(!empty($print['lot_number']) && !empty($page_product->lot_number)): ?>
                                <span style="font-size: <?php echo e(max(8, 6), false); ?>px">
                                     (<?php echo e($page_product->lot_number, false); ?>)
                                </span>
                            <?php endif; ?>
                        </div>
                    <?php endif; ?>

                    
                    <?php if(!empty($print['variations']) && $page_product->is_dummy != 1): ?>
                        <div style="
                            display: block !important; 
                            font-size: <?php echo e(max($print['variations_size'] - 2, 6), false); ?>px;
                            line-height: 1.1;
                            margin-bottom: 1px;
                        ">
                            <?php echo e($page_product->product_variation_name, false); ?>:<b><?php echo e($page_product->variation_name, false); ?></b>
                        </div>
                    <?php endif; ?>

                    
                    <?php
                        $custom_labels = json_decode(session('business.custom_labels'), true);
                        $product_custom_fields = !empty($custom_labels['product']) ? $custom_labels['product'] : [];
                    ?>

                    <?php $__currentLoopData = $product_custom_fields; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $index => $cf): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                        <?php
                            $field_name = 'product_custom_field' . $loop->iteration;
                        ?>
                        <?php if(!empty($cf) && !empty($page_product->$field_name ) && !empty($print[$field_name])): ?>
                            <div style="font-size: <?php echo e(max($print[$field_name . '_size'] - 2, 6), false); ?>px; line-height: 1.1; margin-bottom: 1px;">
                                <b><?php echo e($cf, false); ?>:</b> <?php echo e($page_product->$field_name, false); ?>

                            </div>
                        <?php endif; ?>
                    <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>

                </div>

                <div style="width: 100%; text-align: center; flex-shrink: 0;">
                    
                    <?php if(!empty($print['price'])): ?>
                        <div style="
                            font-size: <?php echo e(max($print['price_size'] - 1, 8), false); ?>px;
                            line-height: 1.2;
                            margin: 2px 0;
                            font-weight: bold;
                        ">
                            Prix: <?php echo e(session('currency')['symbol'] ?? '', false); ?><?php if($print['price_type'] == 'inclusive'): ?><?php echo e(number_format($page_product->sell_price_inc_tax, session('business.currency_precision', 2), session('currency')['decimal_separator'], session('currency')['thousand_separator']), false); ?><?php else: ?><?php echo e(number_format($page_product->default_sell_price, session('business.currency_precision', 2), session('currency')['decimal_separator'], session('currency')['thousand_separator']), false); ?><?php endif; ?>
                        </div>
                    <?php endif; ?>

                    
                    <?php if(!empty($print['packing_date']) && !empty($page_product->packing_date)): ?>
                        <div style="
                            font-size: <?php echo e(max($print['packing_date_size'] - 2, 6), false); ?>px; 
                            line-height: 1.1;
                            margin-bottom: 1px;
                        ">
                            <b>Date d'emballage:</b> <?php echo e($page_product->packing_date, false); ?>

                        </div>
                    <?php endif; ?>

                    
                    <?php if(!empty($print['exp_date']) && !empty($page_product->exp_date)): ?>
                        <div style="
                            font-size: <?php echo e(max($print['exp_date_size'] - 2, 6), false); ?>px; 
                            line-height: 1.1;
                            margin-bottom: 2px;
                        ">
                            <b><?php echo app('translator')->get('product.exp_date'); ?>:</b> <?php echo e($page_product->exp_date, false); ?>

                        </div>
                    <?php endif; ?>

                    
                    <?php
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
                    ?>

                    <div style="margin-top: 1px;">
                        <img style="
                            max-width: 95% !important;
                            height: <?php echo e($barcode_details->height*0.18, false); ?>in !important; 
                            display: block;
                            margin: 0 auto;
                        "
                            src="data:image/png;base64,<?php echo e(DNS1D::getBarcodePNG($barcode_value, $barcode_type, 1, 22, [0,0,0], false), false); ?>"
                            alt="Barcode">
                        <div style="font-size: 7px !important; margin-top: 1px; line-height: 1;">
                            <?php echo e($barcode_value, false); ?>

                        </div>
                    </div>
                </div>

            </div>
        </td>

    <?php if($loop->iteration % $barcode_details->stickers_in_one_row == 0): ?>
        </tr>
    <?php endif; ?>
<?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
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
            size: <?php echo e($paper_width, false); ?>in <?php echo e($paper_height, false); ?>in;
            margin-top: <?php echo e($margin_top, false); ?>in !important;
            margin-bottom: <?php echo e($margin_top, false); ?>in !important;
            margin-left: <?php echo e($margin_left, false); ?>in !important;
            margin-right: <?php echo e($margin_left, false); ?>in !important;
        }
        
        * {
            -webkit-print-color-adjust: exact !important;
            print-color-adjust: exact !important;
        }
    }
</style><?php /**PATH D:\Ktalyz_Rodolphe\MSSOTCK\gestion_boutique\resources\views/labels/partials/preview_2.blade.php ENDPATH**/ ?>