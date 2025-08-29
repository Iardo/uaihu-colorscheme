.. comment

==============
Document Title
==============

Section
=======

Subsection
----------

A paragraph with *emphasis*, **strong**, ``literal`` and a `link <https://example.com>`_.
A reference to a footnote [1]_ and a substitution |name|.

.. [1] Footnote text.
.. |name| replace:: Replaced text

.. note::
   An admonition directive.

.. code-block:: python
   :linenos:

   def hello():
       print("hello")

* bullet item
* another item

#. auto-numbered item
#. another item

term
    Definition of the term.

:field: value
:ref:`target-label` and :doc:`other`

.. _target-label:

::

    literal block
