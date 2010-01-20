Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXkJT-00071T-PT
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 18:50:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXkJQ-0006x1-Im
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:50:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXkJM-0006rb-O3
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:50:12 -0500
Received: from [199.232.76.173] (port=57598 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXkJM-0006rI-JO
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:50:08 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:29448)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NXkJL-0005ZQ-PM
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:50:08 -0500
Received: by fg-out-1718.google.com with SMTP id 19so975422fgg.12
	for <grub-devel@gnu.org>; Wed, 20 Jan 2010 15:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=VCJouFhfRo8qJz3204GtNkVorDaQb982/nCxy99PWmM=;
	b=JKX8xOVw0QrJBAfbsAW6m7YAOpkjI0+saNpLrnu3cWk69ZmU/UbUGZ291qE3+AqPQJ
	+uujmX72m63W4t0Uw4GUiqqLYbpP52T5FyFq01QjE6pW9AVoQh1OCPFbYOslIhM1Jmyc
	A60Hvo//qw8cO/77npljKuSOJI4gVOVhE6h5I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=hw9NOcdaUK8D0JCx9EdDaLHWN7H4xzEHAQeOqoNcr9vgdjsKcEI+CmddmbWiOpR7f5
	NKOfRGO0Pu3+yakVwr5LCWrA93k4VTOgfmKWNGtqGnNz/GAwmEmphXNPcgweiGQa/0qF
	0o08NhyiFFzWJm0vUEvFM0LsMqpPFLRTRFQUY=
Received: by 10.87.11.34 with SMTP id o34mr850557fgi.26.1264031405073;
	Wed, 20 Jan 2010 15:50:05 -0800 (PST)
Received: from debian.bg45.phnet (58-38.203-62.cust.bluewin.ch [62.203.38.58])
	by mx.google.com with ESMTPS id 12sm915881fgg.2.2010.01.20.15.50.02
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 20 Jan 2010 15:50:04 -0800 (PST)
Message-ID: <4B5796A3.80009@gmail.com>
Date: Thu, 21 Jan 2010 00:49:55 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig654D0D674500860EF8610D57"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [multiboot2] Tagged multiboot2 header
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Jan 2010 23:50:13 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig654D0D674500860EF8610D57
Content-Type: multipart/mixed;
 boundary="------------020509020004000009000508"

This is a multi-part message in MIME format.
--------------020509020004000009000508
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Current multiboot header has number of problems:
- Bitfields. They place a limit on 16 mandatory and 16 optional
features. This forces us to carefully consider every flag and sometimes
squash marginally related requirements together.
- Whether flag is ignorable or not is a part of specification and can't
be decided by target image. Something that is fatal for one image may be
a workable condition for another one. E.g. if header request that
modules are page-aligned it may be able to handle non-aligned modules
but be much slower for them.
- It doesn't specify architecture.
- Header addresses are fixed so if you want to specify a field at offset
128 but none of fields at lower offset you still have to reserve 132 byte=
s.
Possible solution is to use tags. Ammendment proposal attached

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------020509020004000009000508
Content-Type: text/x-diff;
 name="mbh-spec.diff"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
 filename="mbh-spec.diff"

=3D=3D=3D modified file 'doc/multiboot.texi'
--- doc/multiboot.texi	2010-01-16 16:27:35 +0000
+++ doc/multiboot.texi	2010-01-20 23:43:58 +0000
@@ -344,8 +344,10 @@
 @menu
 * Header layout::               The layout of Multiboot header
 * Header magic fields::         The magic fields of Multiboot header
-* Header address fields::      =20
-* Header graphics fields::     =20
+* Header tags::
+* Information request header tag::
+* Address header tag::      =20
+* Console header tags::     =20
 @end menu
=20
=20
@@ -355,27 +357,17 @@
 The layout of the Multiboot header must be as follows:
=20
 @multitable @columnfractions .1 .1 .2 .5
-@item Offset @tab Type  @tab Field Name    @tab Note
-@item 0      @tab u32 @tab magic         @tab required
-@item 4      @tab u32 @tab flags         @tab required
-@item 8      @tab u32 @tab checksum      @tab required
-@item 12     @tab u32 @tab header_addr   @tab if flags[16] is set
-@item 16     @tab u32 @tab load_addr     @tab if flags[16] is set
-@item 20     @tab u32 @tab load_end_addr @tab if flags[16] is set
-@item 24     @tab u32 @tab bss_end_addr  @tab if flags[16] is set
-@item 28     @tab u32 @tab entry_addr    @tab if flags[16] is set
-@item 32     @tab u32 @tab mode_type     @tab if flags[2] is set
-@item 36     @tab u32 @tab width         @tab if flags[2] is set
-@item 40     @tab u32 @tab height        @tab if flags[2] is set
-@item 44     @tab u32 @tab depth         @tab if flags[2] is set
+@item Offset @tab Type  @tab Field Name   @tab Note
+@item 0      @tab u32 @tab magic          @tab required
+@item 4      @tab u32 @tab architecture   @tab required
+@item 4      @tab u32 @tab header_length  @tab required
+@item 8      @tab u32 @tab checksum       @tab required
+@item 12     @tab u32 @tab tags           @tab required
 @end multitable
=20
-The fields @samp{magic}, @samp{flags} and @samp{checksum} are defined in=

-@ref{Header magic fields}, the fields @samp{header_addr},
-@samp{load_addr}, @samp{load_end_addr}, @samp{bss_end_addr} and
-@samp{entry_addr} are defined in @ref{Header address fields}, and the
-fields @samp{mode_type}, @samp{width}, @samp{height} and @samp{depth} ar=
e
-defined in @ref{Header graphics fields}.
+The fields @samp{magic}, @samp{architecture}, @samp{header_length} and @=
samp{checksum} are defined in @ref{Header magic fields}, @samp{tags}
+are defined in @ref{Header tags}. All fields are in native endianness.
+On bi-endian platforms native-endianness means the endiannes OS image st=
arts in.
=20
=20
 @node Header magic fields
@@ -384,58 +376,87 @@
 @table @samp
 @item magic
 The field @samp{magic} is the magic number identifying the header,
-which must be the hexadecimal value @code{0x1BADB002}.
-
-@item flags
-The field @samp{flags} specifies features that the OS image requests or
-requires of an boot loader. Bits 0-15 indicate requirements; if the
-boot loader sees any of these bits set but doesn't understand the flag
-or can't fulfill the requirements it indicates for some reason, it must
-notify the user and fail to load the OS image. Bits 16-31 indicate
-optional features; if any bits in this range are set but the boot loader=

-doesn't understand them, it may simply ignore them and proceed as
-usual. Naturally, all as-yet-undefined bits in the @samp{flags} word
-must be set to zero in OS images. This way, the @samp{flags} fields
-serves for version control as well as simple feature selection.
-
-If bit 0 in the @samp{flags} word is set, then all boot modules loaded
-along with the operating system must be aligned on page (4KB)
-boundaries. Some operating systems expect to be able to map the pages
-containing boot modules directly into a paged address space during
-startup, and thus need the boot modules to be page-aligned.
-
-If bit 1 in the @samp{flags} word is set, then information on available
-memory via at least the @samp{mem_*} fields of the Multiboot information=

-structure (@pxref{Boot information format}) must be included. If the
-boot loader is capable of passing a memory map (the @samp{mmap_*} fields=
)
-and one exists, then it may be included as well.
-
-If bit 2 in the @samp{flags} word is set, information about the video
-mode table (@pxref{Boot information format}) must be available to the
-kernel.
-
-If bit 16 in the @samp{flags} word is set, then the fields at offsets
-12-28 in the Multiboot header are valid, and the boot loader should use
-them instead of the fields in the actual executable header to calculate
-where to load the OS image. This information does not need to be
-provided if the kernel image is in @sc{elf} format, but it @emph{must}
-be provided if the images is in a.out format or in some other
-format. Compliant boot loaders must be able to load images that either
-are in @sc{elf} format or contain the load address information embedded
-in the Multiboot header; they may also directly support other executable=

-formats, such as particular a.out variants, but are not required to.
+which must be the hexadecimal value @code{0xE85250D6}.
+
+@item architecture
+The field @samp{architecture} specifies the Central Processing Unit
+Instruction Set Architecture. Since @samp{magic} isn't a palindrome
+it already specifies the endianness ISAs differing only in endianness
+recieve the same ID. @samp{0} means 32-bit (protected) mode of i386.
+
+@item header_length
+The field @samp{header_length} specifies the Length of multiboot header
+in bytes including magic fields.
+
=20
 @item checksum
 The field @samp{checksum} is a 32-bit unsigned value which, when added
-to the other magic fields (i.e. @samp{magic} and @samp{flags}), must
-have a 32-bit unsigned sum of zero.
+to the other magic fields (i.e. @samp{magic}, @samp{architecture}=20
+and @samp{header_length}), must have a 32-bit unsigned sum of zero.
 @end table
=20
=20
-@node Header address fields
-@subsection The address fields of Multiboot header
-
-All of the address fields enabled by flag bit 16 are physical addresses.=

+@node Header tags
+@subsection General tag structure
+Tags constitutes a buffer of structures immediately following each other=
=2E
+Every structure has following format:
+
+@example
+@group
+        +-------------------+
+0       | type              |
+4       | size              |
+8-11    | optional          |
+        +-------------------+
+@end group
+@end example
+
+@samp{type} contains an identifier of contents of the rest of the tag.
+@samp{size} contains the size of tag including header fields.
+@samp{optional} is set to 1 if bootloader may ignore this tag if it=20
+lacks relevant support.
+Tags are terminated by a tag of type @samp{0} and size @samp{12}.
+
+@node Information request header tag
+@subsection Multiboot information request
+
+@example
+@group
+        +-------------------+
+0       | type =3D 1          |
+4       | size =3D 16         |
+8       | optional          |
+12-15   | mbi_tag_type      |
+        +-------------------+
+@end group
+@end example
+
+If this tag is present and @samp{optional} is set to @samp{0} informatio=
n
+conveyed by tag type @samp{mbi_tag_type} must be present.=20
+
+Note: it doesn't garantee that any tags of type @samp{mbi_tag_type} will=

+actually be present. E.g. on a videoless system even if you requested ta=
g
+@samp{8} no tags of type @samp{8} will be present in mbi.
+
+
+@node Address header tag
+@subsection The address tag of Multiboot header
+
+@example
+@group
+        +-------------------+
+0       | type =3D 2          |
+4       | size =3D 28         |
+8       | optional          |
+12      | header_addr       |
+16      | load_addr         |
+20      | load_end_addr     |
+24-27   | entry_addr        |
+        +-------------------+
+@end group
+@end example
+
+All of the address fields in this tag are physical addresses.
 The meaning of each is as follows:
=20
 @table @code
@@ -472,23 +493,46 @@
 @end table
=20
=20
-@node Header graphics fields
-@subsection The graphics fields of Multiboot header
-
-All of the graphics fields are enabled by flag bit 2. They specify the
-preferred graphics mode. Note that that is only a @emph{recommended}
+@node Console header tags
+@subsection The interractive console request
+
+@example
+@group
+        +-------------------+
+0       | type =3D 3          |
+4       | size =3D 12         |
+8-11    | optional          |
+        +-------------------+
+@end group
+@end example
+
+If this tag is present at least one of supported consoles must be presen=
t
+and information about it must be available in mbi.
+
+@subsection The framebuffer tag of Multiboot header
+
+@example
+@group
+        +-------------------+
+0       | type =3D 4          |
+4       | size =3D 24         |
+8       | optional          |
+12      | width             |
+16      | height            |
+20-23   | depth             |
+        +-------------------+
+@end group
+@end example
+
+
+This tag specifies the preferred graphics mode. If this tag is present
+bootloader assumes that the payload has framebuffer support.
+Note that that is only a @emph{recommended}
 mode by the OS image. Boot loader may choose a different mode if it sees=
 fit.
=20
 The meaning of each is as follows:
=20
 @table @code
-@item mode_type
-Contains @samp{0} for linear graphics mode or @samp{1} for
-EGA-standard text mode. Everything else is reserved for future
-expansion. Note that the boot loader may set a text mode even if this
-field contains @samp{0}, or set a video mode even if this field contains=

-@samp{1}.
-
 @item width
 Contains the number of the columns. This is specified in pixels in a
 graphics mode, and in characters in a text mode. The value zero
@@ -505,6 +549,36 @@
 preference.
 @end table
=20
+@subsection The EGA text tag of Multiboot header
+
+@example
+@group
+        +-------------------+
+0       | type =3D 5          |
+4       | size =3D 12         |
+8-11    | optional          |
+        +-------------------+
+@end group
+@end example
+
+This tag indicates that the OS image has EGA text support.
+
+
+@node Module alignment header tag
+@subsection Module alignment tag
+
+@example
+@group
+        +-------------------+
+0       | type =3D 6          |
+4       | size =3D 12         |
+8-11    | optional          |
+        +-------------------+
+@end group
+@end example
+
+If this tag is present modules must be page aligned.
+
=20
 @node Machine state
 @section Machine state


--------------020509020004000009000508--

--------------enig654D0D674500860EF8610D57
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktXlqoACgkQNak7dOguQglf+QEAhM4xbe5v4Adz32uJPL1ZfOSe
o30TAcNxO/BWMVeUKsAA/iWsAOjERa1Xa/k4HZ6eJRXxQZv6hOn+PKHsN/nIklPp
=JlEX
-----END PGP SIGNATURE-----

--------------enig654D0D674500860EF8610D57--


