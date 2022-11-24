Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oyBq2-0005HF-TL
	for mharc-grub-devel@gnu.org; Thu, 24 Nov 2022 08:00:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oyBq0-0005G6-Ox
 for grub-devel@gnu.org; Thu, 24 Nov 2022 08:00:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oyBpy-0006rF-D6
 for grub-devel@gnu.org; Thu, 24 Nov 2022 08:00:20 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59698 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2168261AbiKXNAP (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Nov 2022 14:00:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Nov 2022 14:00:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] loader: Ensure the newc pathname is NULL-terminated
Message-ID: <20221124130004.tvd2zc4ruqc6rn73@tomti.i.net-space.pl>
References: <20221123064021.7318-1-glin@suse.com>
 <20221123144454.ycs4imug346evrh7@tomti.i.net-space.pl>
 <20221124035428.vhntablvjatducmt@GaryLaptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221124035428.vhntablvjatducmt@GaryLaptop>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Nov 2022 13:00:21 -0000

On Thu, Nov 24, 2022 at 11:54:28AM +0800, Gary Lin via Grub-devel wrote:
> On Wed, Nov 23, 2022 at 03:44:54PM +0100, Daniel Kiper wrote:
> > On Wed, Nov 23, 2022 at 02:40:21PM +0800, Gary Lin via Grub-devel wrote:
> > > Per "man 5 cpio", the namesize in the cpio header includes the trailing
> > > NULL byte of the pathname and the pathname is followed by NULL bytes, but
> >
> > s/NULL/NUL/ and below please...
> >
> Will fix in v2.

Thanks!

> > > the current implementation excludes the trailing NULL byte when making
> > > the newc header plus the pathname. Although make_header() would pad the
> > > pathname string, the padding won't happen when strlen(name) +
> > > sizeof(struct newc_head) is a multiple of 4, and the non-NULL-terminated
> > > pathname may lead to unexpected results.
> > >
> > > For example, when loading linux with the following command:
> > >
> > >     linux /boot/vmlinuz
> > >     initrd newc:test12:/boot/test12 /boot/initrd
> > >
> > > Since strlen("test12") + sizeof(struct newc_head) is 116 = 29 * 4, there
> > > is no padding for the pathname, and the following error may show during
> > > linux boot:
> > >
> > >     Initramfs unpacking failed: ZSTD-compressed data is trunc
> > >
> > > To avoid the potential problems, this commit includes the NULL byte when
> > > calling make_header() and adjusts the initrd size accordingly.
> > >
> > > Signed-off-by: Gary Lin <glin@suse.com>
> > > ---
> > >  grub-core/loader/linux.c | 16 +++++++++-------
> > >  1 file changed, 9 insertions(+), 7 deletions(-)
> > >
> > > diff --git a/grub-core/loader/linux.c b/grub-core/loader/linux.c
> > > index 830360172..2b26d293f 100644
> > > --- a/grub-core/loader/linux.c
> > > +++ b/grub-core/loader/linux.c
> > > @@ -127,12 +127,14 @@ insert_dir (const char *name, struct dir **root,
> > >  	  n->name = grub_strndup (cb, ce - cb);
> > >  	  if (ptr)
> > >  	    {
> > > +              char *tmp_name = grub_strndup (name, ce - name);
> >
> > Why is this needed?
> Because I need the extra '\0' for make_header(). For example, if "name"
> is "dir123/file", insert_dir() only sends 'd''i''r''1''2''3' to
> make_header() to create the header like this:
>
> 00000070  30 37 30 37 30 31 32 31  38 33 32 41 37 43 30 30 |07070121832A7C00|
> 00000080  30 30 34 31 45 44 30 30  30 30 30 33 45 38 30 30 |0041ED000003E800|
> 00000090  30 30 30 30 36 34 30 30  30 30 30 30 30 33 36 33 |0000640000000363|
> 000000a0  37 37 32 44 43 38 30 30  30 30 30 30 30 30 30 30 |772DC80000000000|
> 000000b0  30 30 30 30 30 38 30 30  30 30 30 30 31 33 30 30 |0000080000001300|
> 000000c0  30 30 30 30 30 30 30 30  30 30 30 30 30 30 30 30 |0000000000000000|
> 000000d0  30 30 30 30 30 36 30 30  30 30 30 30 30 30 64 69 |00000600000000di|
> 000000e0  72 31 32 33 30 37 30 37  30 31 31 31 34 44 37 46 |r123070701114D7F|
>                    ^
>                    end of "dir123"
>
> As you can see, the pathname is ended without '\0', and it violates the
> cpio format. If we give make_header() the extra '\0':
>
> 00000070  30 37 30 37 30 31 32 31  38 33 32 41 37 43 30 30 |07070121832A7C00|
> 00000080  30 30 34 31 45 44 30 30  30 30 30 33 45 38 30 30 |0041ED000003E800|
> 00000090  30 30 30 30 36 34 30 30  30 30 30 30 30 33 36 33 |0000640000000363|
> 000000a0  37 37 32 44 43 38 30 30  30 30 30 30 30 30 30 30 |772DC80000000000|
> 000000b0  30 30 30 30 30 38 30 30  30 30 30 30 31 33 30 30 |0000080000001300|
> 000000c0  30 30 30 30 30 30 30 30  30 30 30 30 30 30 30 30 |0000000000000000|
> 000000d0  30 30 30 30 30 37 30 30  30 30 30 30 30 30 64 69 |00000700000000di|
> 000000e0  72 31 32 33 00 00 00 00  30 37 30 37 30 31 31 31 |r123....07070111|
>
> There are 3 more NUL bytes appended, and the user can safely read the
> pathname without a further check.

OK, this is what I expected. Though please add a comment before
grub_strndup() call and shortly say what is happening here.

> > And if it is needed you have to check for NULL here.
> Okay. Will add the check in v2.
>
> > I do not mention that formatting is broken too. You use spaces instead
> > of tabs here and below.
> >
> I thought the indentation is 2-space without tab. Will convert 8 spaces
> into one tab.

Cool! Thank you!

> > >  	      grub_dprintf ("linux", "Creating directory %s, %s\n", name, ce);
> > > -	      ptr = make_header (ptr, name, ce - name,
> > > +	      ptr = make_header (ptr, tmp_name, ce - name + 1,
> > >  				 040777, 0);
> > > +              grub_free (tmp_name);
> > >  	    }
> > >  	  if (grub_add (*size,
> > > -		        ALIGN_UP ((ce - (char *) name)
> > > +		        ALIGN_UP ((ce - (char *) name + 1)
> > >  				  + sizeof (struct newc_head), 4),
> > >  			size))
> > >  	    {
> > > @@ -191,7 +193,7 @@ grub_initrd_init (int argc, char *argv[],
> > >  		  grub_initrd_close (initrd_ctx);
> > >  		  return grub_errno;
> > >  		}
> > > -	      name_len = grub_strlen (initrd_ctx->components[i].newc_name);
> > > +	      name_len = grub_strlen (initrd_ctx->components[i].newc_name) + 1;
> > >  	      if (grub_add (initrd_ctx->size,
> > >  			    ALIGN_UP (sizeof (struct newc_head) + name_len, 4),
> > >  			    &initrd_ctx->size) ||
> > > @@ -205,7 +207,7 @@ grub_initrd_init (int argc, char *argv[],
> > >  	{
> > >  	  if (grub_add (initrd_ctx->size,
> > >  			ALIGN_UP (sizeof (struct newc_head)
> > > -				  + sizeof ("TRAILER!!!") - 1, 4),
> > > +				  + sizeof ("TRAILER!!!"), 4),
> >
> > This change looks strange and begs for explanation in the patch.
> >
> The adjustment is to match the change of "TRAILER!!!" below.
>
> > >  			&initrd_ctx->size))
> > >  	    goto overflow;
> > >  	  free_dir (root);
> > > @@ -233,7 +235,7 @@ grub_initrd_init (int argc, char *argv[],
> > >        initrd_ctx->size = ALIGN_UP (initrd_ctx->size, 4);
> > >        if (grub_add (initrd_ctx->size,
> > >  		    ALIGN_UP (sizeof (struct newc_head)
> > > -			      + sizeof ("TRAILER!!!") - 1, 4),
> > > +			      + sizeof ("TRAILER!!!"), 4),
> >
> > Ditto and bellow...
> >
> > >  		    &initrd_ctx->size))
> > >  	goto overflow;
> > >        free_dir (root);
> > > @@ -304,7 +306,7 @@ grub_initrd_load (struct grub_linux_initrd_context *initrd_ctx,
> > >  	}
> > >        else if (newc)
> > >  	{
> > > -	  ptr = make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!") - 1,
> > > +	  ptr = make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!"),
> > >  			     0, 0);
> The "TRAILER!!!" header should count the NUL byte, not ignore it.

Again, I expected this. However, this is not obvious at first sight. So, please
mention these changes in the commit message too. One sentence is enough.

Daniel

