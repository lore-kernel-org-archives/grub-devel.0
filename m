Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSOgd-0008FF-EV
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 01:11:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSOgb-0008Ci-KD
	for grub-devel@gnu.org; Sun, 19 Jul 2009 01:11:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSOgX-0008AS-6k
	for grub-devel@gnu.org; Sun, 19 Jul 2009 01:11:45 -0400
Received: from [199.232.76.173] (port=48046 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSOgX-0008AP-0Q
	for grub-devel@gnu.org; Sun, 19 Jul 2009 01:11:41 -0400
Received: from c60.cesmail.net ([216.154.195.49]:30303)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MSOgW-00004x-Gh
	for grub-devel@gnu.org; Sun, 19 Jul 2009 01:11:40 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 19 Jul 2009 01:11:38 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 19 Jul 2009
	01:11:29 -0400
Message-ID: <20090719011129.nnkkuesb4cwwwoos-cebfxv@webmail.spamcop.net>
Date: Sun, 19 Jul 2009 01:11:29 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <d7ead6de0907171230m2c196f1bh6d28013547d1f974@mail.gmail.com>
	<d7ead6de0907171535q12e3e542m47ac33ea59dadf67@mail.gmail.com>
In-Reply-To: <d7ead6de0907171535q12e3e542m47ac33ea59dadf67@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] AFS fixes and improvements
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 19 Jul 2009 05:11:45 -0000

Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

> Update: added symlink support
>
> On Fri, Jul 17, 2009 at 9:30 PM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
>> Hello. Currently I'm coding BFS (filesystem of BeOS and Haiku) which
>> is similar to AFS. So I took the later as codebase. I found some bugs
>> and incompletenesses in it. Here is the fix. Tested using grub-fstest
>> on virtual machine image downloaded from Syllable website and then
>> successfully booted from it using grub-mkrescue image

Many changes have no value at all, e.g.:

-#define        GRUB_AFS_SBLOCK_MAGIC1  0x41465331      /* AFS1 */
+/* AFS1 in hexadecimal.  */
+#define        GRUB_AFS_SBLOCK_MAGIC1  0x41465331
  #define        GRUB_AFS_SBLOCK_MAGIC2  0xdd121031
  #define        GRUB_AFS_SBLOCK_MAGIC3  0x15b6830e

The original comment suggested that only the first value made it clear =20
that only the first value is AFS1.  Now it's unclear.  There is no =20
need to point out that AFS1 is in hexadecimal notation.  It's obvious =20
to anyone competent to read C code.  Besides, there is no need to =20
single out AFS1.

-  grub_uint32_t index_type;            /* Key data-key only used for =20
index files */
+  /* Key data-key only used for index files. */
+  grub_uint32_t index_type;
    grub_uint32_t inode_size;

The same comment applies.

-  if ((! dir->inode.stream.size) ||
+  if ((dir->inode.stream.size =3D=3D 0) ||

The later is marginally better, but it would be easier to review your =20
patches if you don't include such changes.

Double semicolons can be removed in all files, and it doesn't need a review.

It's better to split fixes from the new features.

I don't have afs images around.  It would be great if you test all new =20
functionality with valgrind.  It's very good at finding mistakes in =20
the code.

--=20
Regards,
Pavel Roskin


