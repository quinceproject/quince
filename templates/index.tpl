{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}
{extends file=$layout}

{block name='breadcrumb'}{/block}

{block name='content_columns'}
  {block name='left_column'}{/block}

  {block name='content_wrapper'}
    <div id="center-column" class="center-column page">
      {hook h="displayContentWrapperTop"}

      {block name='content'}
        {block name='page_content_container'}
          <div id="content" class="page-content page-content--home">
            {block name='page_content_top'}{/block}

            {block name='page_content'}
              {block name='hook_home'}
                {* Stroną główną układa wyłącznie silnik Quince (Strona główna
                   w panelu). Moduły podpięte do displayHome przez PrestaShopa
                   (bestsellery, polecane, promocje, slider) nie pokazują się
                   tu same, nawet gdy mają co wyświetlić. *}
                {hook h='displayHome' mod='quince_engine'}
              {/block}
            {/block}
          </div>
        {/block}
      {/block}

      {hook h="displayContentWrapperBottom"}
    </div>
  {/block}

  {block name='right_column'}{/block}
{/block}
