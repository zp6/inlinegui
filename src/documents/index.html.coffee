---
layout: 'default'
---

aside '.app', ->
	aside '.loadbar', ->

	nav '.menu', ->
		span '.left', ->
			span '.link.link-admin', ->
				text 'Admin'

			span '.link.link-site', ->
				text 'Site'

			span '.link.link-page', ->
				text 'Page'

		span '.right.show-page', ->
			#span '.status', ->
			#	'Changes saved at 10:41am'

			span '.button.button-save', 'data-loadclassname':'save', ->
				span '.active-text', ->
					'Saving...'
				span '.inactive-text', ->
					'Save'

			span '.button.button-cancel', 'data-loadclassname':'cancel', ->
				span '.active-text', ->
					'Cancelling...'
				span '.inactive-text', ->
					'Cancel'

			span '.toggle.toggle-source', ->
				span '.icon.icon-code', ->

			span '.toggle.toggle-meta', ->
				span '.icon.icon-info', ->

			span '.toggle.toggle-preview', ->
				span '.icon.icon-globe', ->

	section '.login.modal.main.show-login', ->
		img '.button.button-login', alt:'Login', src:'/images/login.png', width:'95px', height:'25px', ->

	section '.site-add.modal.main.show-admin', ->
		header ->
			span '.title', -> 'Add Site'

		div '.body', ->
			form '.site-add-form', action:'', method:'PUT', ->
				div '.field.field-url', ->
					label -> 'Site URL'
					input type:'text', value:'http://localhost:9778', ->

				div '.field.field-token', ->
					label -> 'Security Token'
					input type:'text', value:'blah', ->

				div '.field.field-name', ->
					label -> 'Site Name'
					input type:'text', placeholder:'Optional', ->

				input '.button.button-save', type:'submit', value:'Save'

				button '.button.button-cancel', ->
					'Cancel'


	aside '.site-list-container', -> \
	section '.site-list.main.show-admin', ->
		header ->
			span '.title', ->
				'Sites'

			ul '.button.button-drop', ->
				li '.button.button-add-site', ->
					text 'Add Site'
					span '.icon.icon-plus', ->

		div '.body', ->
			div '.content-table.sites', ->
				div '.content-row.content-row-header', ->
					div '.content-cell.content-cell-name', ->
						'Location'

				div '.content-row.content-row-site', 'data-site':1, ->
					div '.content-cell.content-cell-name', ->
						span '.content-name', title:'Open site', ->
							'http://localhost:9778'
						span '.content-buttons', ->
							span '.button.button-delete', title:'Delete file', ->
								span '.icon.icon-trash', ->
								text 'Delete'

	section '.file-upload.modal', ->
		header ->
			span '.title', -> 'Upload Files'

		div '.body', ->
			div '.upload-drop-zone', ->
				span '.icon.icon-upload', ->
				text 'Drop files here'
				span '.upload-or', -> 'or'
				label '.button.button-browse', ->
					text 'Browse Files'
					input '.upload-file-input', type:'file', multiple:'multiple', ->

			div '.upload-file-list', ->

			div '.upload-actions', ->
				input '.button.button-save.upload-submit', type:'submit', value:'Upload', ->
				button '.button.button-cancel.upload-cancel', -> 'Cancel'

	section '.page-create.modal', ->
		header ->
			span '.title', -> 'Create New Page'

		div '.body', ->
			form '.page-create-form', action:'', method:'PUT', ->
				div '.field.field-page-title', ->
					label -> 'Page Title'
					input '.create-page-title', type:'text', placeholder:'My New Page', ->

				div '.field.field-page-filename', ->
					label -> 'Filename'
					input '.create-page-filename', type:'text', placeholder:'my-new-page.html', ->

				div '.field.field-page-layout', ->
					label -> 'Layout'
					select '.create-page-layout', ->
						option value:'default', -> 'default'

				div '.field.field-page-template', ->
					label -> 'Page Template'
					select '.create-page-template', ->
						option value:'', -> 'Blank Page'
						option value:'page', -> 'Page'
						option value:'post', -> 'Post'

				div '.field.field-page-tags', ->
					label -> 'Tags (comma separated)'
					input '.create-page-tags', type:'text', placeholder:'tag1, tag2', ->

				div '.create-page-actions', ->
					input '.button.button-save.create-page-submit', type:'submit', value:'Create Page'
					button '.button.button-cancel.create-page-cancel', -> 'Cancel'

	aside '.page-list-container', -> \
	section '.page-list.main.show-site', ->
		header ->
			span '.title', ->
				select '.collection-list', ->
					option -> 'Database'
					option -> 'Documents'
					option -> 'Layouts'

			ul '.button-drop', ->
				li ->
					text 'Add new'
					span '.icon.icon-plus', ->
				li '.button.button-add-page', -> 'New Page'
				li '.button.button-add-document', -> 'Document'
				li '.button.button-add-upload', -> 'Upload'

		div '.body', ->
			div '.content-table.files', ->
				div '.content-row.content-row-header', ->
					div '.content-cell.content-cell-name', ->
						'Title'
					div '.content-cell.content-cell-tags', ->
						'Tags'
					div '.content-cell.content-cell-date', ->
						'Date'

				div '.content-row.content-row-file', ->
					div '.content-cell.content-cell-name', ->
						span '.content-name', title:'Open file', ->
							'File title'
						span '.content-buttons', ->
							span '.button.button-edit', title:'Edit file', ->
								span '.icon.icon-edit', ->
								text 'Edit'
							span '.button.button-delete', title:'Delete file', ->
								span '.icon.icon-trash', ->
								text 'Delete'
					div '.content-cell.content-cell-tags', ->
						'File tags'
					div '.content-cell.content-cell-date', ->
						'File date'

	aside '.page-edit-container', -> \
	section '.page-edit.show-page', ->
		section '.page-source.main', ->
			header '.title', ->
				'Page Source'

			div '.body', ->
				textarea ->

		section '.page-meta.main', ->
			header '.title', ->
				'Page Settings'

			div '.body', ->
				div '.field.field-title', ->
					label ->
						'Title'
					input type:'text', ->

				div '.field.field-date', ->
					label ->
						'Publish Date'
					input type:'date', ->

				div '.field.field-author', ->
					label ->
						'Author'
					select ->
						option -> 'Benjamin Lupton'

				div '.field.field-layout', ->
					label ->
						'Layout'
					select ->
						option -> 'default'

		iframe '.page-preview', ->
