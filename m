Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnIbT-0003GL-LG
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2009 16:24:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnIbS-0003FN-7S
	for grub-devel@gnu.org; Fri, 27 Mar 2009 16:24:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnIbR-0003F3-IH
	for grub-devel@gnu.org; Fri, 27 Mar 2009 16:24:33 -0400
Received: from [199.232.76.173] (port=33223 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnIbR-0003En-AB
	for grub-devel@gnu.org; Fri, 27 Mar 2009 16:24:33 -0400
Received: from ey-out-1920.google.com ([74.125.78.146]:2487)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LnIbQ-0003Xe-SC
	for grub-devel@gnu.org; Fri, 27 Mar 2009 16:24:33 -0400
Received: by ey-out-1920.google.com with SMTP id 13so243961eye.24
	for <grub-devel@gnu.org>; Fri, 27 Mar 2009 13:24:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=QzNIjVZ8HvPjCicvHKM9kiloBZCrMOQmMNyU9x2xKgY=;
	b=O8i8v+G74QuLEzGAHBMWn8WHHeez0Cwrn6W5xQMjQWBSWPV4lAz/JThofM9gFVzXQM
	Yo/y/PvsH0QPUa69ye534xGJLXLRJBhBMqKlrYFxV0LYuPsEa1sh48H16e2N3KXmqEtc
	5fuOIsDlxhOwU/neUfNtZJI87MBN/pNfbC8wQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=d+tYNRiArIWFVuVmP99FMb2m2BkPJanNYEAqaLVYSw5vKQveaR5e6EbNKVZaLQzcMc
	9HgruuokFimfe+R36aVrtWpKGe85mySMU4G8qKPjIiTlellrvn4WiyazwpTLWmthiPMI
	CGeQVfLqJbgBnJbG/E74sWYBKdtAMenaTO+oc=
MIME-Version: 1.0
Received: by 10.210.91.17 with SMTP id o17mr1916482ebb.24.1238185471328; Fri, 
	27 Mar 2009 13:24:31 -0700 (PDT)
In-Reply-To: <20090327123834.GA467@localdomain>
References: <20090324200713.GA15132@localdomain> <1238128961.21597.1.camel@mj>
	<20090327123834.GA467@localdomain>
Date: Fri, 27 Mar 2009 21:24:31 +0100
Message-ID: <d7ead6de0903271324t19d9dd63l18dde641575ecfdb@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c3e9e2f42b904661f853b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: unknown command 'boot' with coreboot/grub2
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
X-List-Received-Date: Fri, 27 Mar 2009 20:24:34 -0000

--0015174c3e9e2f42b904661f853b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Have you updated the grub2 completely? (including core.img)

On Fri, Mar 27, 2009 at 1:38 PM, Ward Vandewege <ward@gnu.org> wrote:

> On Fri, Mar 27, 2009 at 12:42:41AM -0400, Pavel Roskin wrote:
> > On Tue, 2009-03-24 at 16:07 -0400, Ward Vandewege wrote:
> > > I've built grub2 from source (r2045). My modules list is:
> > >
> > > MODULES="minicmd normal ls cat help ext2 iso9660 reiserfs xfs fat pc
> gpt ata
> > > serial memdisk multiboot linux configfile search tar"
> > >
> > > but when booting a multiboot xen kernel I get
> > >
> > >  unknown command 'boot'
> > >
> > > My grub stanza is:
> > >
> > >   menuentry "Xen 3.1.4" {
> > >     set root=(ata0,1)
> > >     multiboot /boot/xen-3.gz no-real-mode com1=115200,8n1
> console=com1,vga
> > >     module /boot/vmlinuz-2.6.18.8-xen root=/dev/hda1 ro console=tty0
> console=ttyS0,115200n8
> > >     module  /boot/initrd.img-2.6.18.8-xen
> > >   }
> > >
> > > Am I missing a module, or is the order wrong?
> >
> > Perhaps you have the bogus "boot" command elsewhere in grub.cfg.  "boot"
> > used to be a module.  You may have stale boot.mod installed.
>
> It works fine with bochs + grub2, with the same grub.cfg.
>
> The grub.cfg file does not have the boot keyword anywhere.
>
> There is no boot.mod file anywhere in my grub2 tree.
>
> Thanks,
> Ward.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0015174c3e9e2f42b904661f853b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Have you updated the grub2 completely? (including core.img)<br><br><div cla=
ss=3D"gmail_quote">On Fri, Mar 27, 2009 at 1:38 PM, Ward Vandewege <span di=
r=3D"ltr">&lt;<a href=3D"mailto:ward@gnu.org">ward@gnu.org</a>&gt;</span> w=
rote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"im"=
>On Fri, Mar 27, 2009 at 12:42:41AM -0400, Pavel Roskin wrote:<br>
&gt; On Tue, 2009-03-24 at 16:07 -0400, Ward Vandewege wrote:<br>
&gt; &gt; I&#39;ve built grub2 from source (r2045). My modules list is:<br>
&gt; &gt;<br>
&gt; &gt; MODULES=3D&quot;minicmd normal ls cat help ext2 iso9660 reiserfs =
xfs fat pc gpt ata<br>
&gt; &gt; serial memdisk multiboot linux configfile search tar&quot;<br>
&gt; &gt;<br>
&gt; &gt; but when booting a multiboot xen kernel I get<br>
&gt; &gt;<br>
&gt; &gt; =A0unknown command &#39;boot&#39;<br>
&gt; &gt;<br>
&gt; &gt; My grub stanza is:<br>
&gt; &gt;<br>
&gt; &gt; =A0 menuentry &quot;Xen 3.1.4&quot; {<br>
&gt; &gt; =A0 =A0 set root=3D(ata0,1)<br>
&gt; &gt; =A0 =A0 multiboot /boot/xen-3.gz no-real-mode com1=3D115200,8n1 c=
onsole=3Dcom1,vga<br>
&gt; &gt; =A0 =A0 module /boot/vmlinuz-2.6.18.8-xen root=3D/dev/hda1 ro con=
sole=3Dtty0 console=3DttyS0,115200n8<br>
&gt; &gt; =A0 =A0 module =A0/boot/initrd.img-2.6.18.8-xen<br>
&gt; &gt; =A0 }<br>
&gt; &gt;<br>
&gt; &gt; Am I missing a module, or is the order wrong?<br>
&gt;<br>
&gt; Perhaps you have the bogus &quot;boot&quot; command elsewhere in grub.=
cfg. =A0&quot;boot&quot;<br>
&gt; used to be a module. =A0You may have stale boot.mod installed.<br>
<br>
</div>It works fine with bochs + grub2, with the same grub.cfg.<br>
<br>
The grub.cfg file does not have the boot keyword anywhere.<br>
<br>
There is no boot.mod file anywhere in my grub2 tree.<br>
<br>
Thanks,<br>
<font color=3D"#888888">Ward.<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--0015174c3e9e2f42b904661f853b--


