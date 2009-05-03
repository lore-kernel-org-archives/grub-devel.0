Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0Xlm-0006bX-5G
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 05:13:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0Xlk-0006aH-8v
	for grub-devel@gnu.org; Sun, 03 May 2009 05:13:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0Xlf-0006XD-5r
	for grub-devel@gnu.org; Sun, 03 May 2009 05:13:55 -0400
Received: from [199.232.76.173] (port=51519 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0Xlf-0006X1-00
	for grub-devel@gnu.org; Sun, 03 May 2009 05:13:51 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:35837)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0Xle-00061j-Nx
	for grub-devel@gnu.org; Sun, 03 May 2009 05:13:50 -0400
Received: by ewy6 with SMTP id 6so3321350ewy.42
	for <grub-devel@gnu.org>; Sun, 03 May 2009 02:13:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=IU8w4qXgPPbNFAz37uPiBecPUFWvP0YlN41fwYUkHsE=;
	b=e3QdCMIv5gv/HbExsEDJcs6749pyQ/xtbzdpX8YSENKk6O2unXNn87XpBgK+/ZPNMy
	WTdOc8ZgfYO9q89XegLzEIukNWNoQx82GsPRzpMbBkvMFwRXus8WwZSVLcw1ghsMJWp4
	oL349AsUU17XX5pplD7sAWVqdhjAklJcl4HJk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=vx1FZ759renpzncgwMewKVbGHZtjPNG5Tm2jSIAzWhKAIbZidAi26Bt4qtbcGtctX9
	AIJL5im82EmcX6pr7BTmnq7Tj48ms5Q0q0TAzPstOybrTNu6Jce6pEG19rYCszUMic6Q
	ZWfpWhlFQWFzH9DIbetT7d+0/NNaeU/5wUE38=
MIME-Version: 1.0
Received: by 10.210.82.13 with SMTP id f13mr1475676ebb.29.1241342029967; Sun, 
	03 May 2009 02:13:49 -0700 (PDT)
In-Reply-To: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
Date: Sun, 3 May 2009 11:13:49 +0200
Message-ID: <d7ead6de0905030213v28a80ee8qcd311e12c6aaa15b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c17b4bdb0f90468fe7643
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Sun, 03 May 2009 09:13:56 -0000

--0015174c17b4bdb0f90468fe7643
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Added code for mmap services and commited

On Sun, Apr 12, 2009 at 9:19 PM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> This patch allows you to load amd64 freebsd kernel directly, here is an
> example:
>
> set root=(hd0,1,a)
> freebsd /boot/kernel/kernel
> freebsd_loadenv /boot/device.hints
> set FreeBSD.vfs.root.mountfrom=ufs:/dev/ad0s1a
> boot
>
> Test successfully on FreeBSD 7.1 amd64.
>
> --
> Bean
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c17b4bdb0f90468fe7643
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Added code for mmap services and commited<br><br><div class=3D"gmail_quote"=
>On Sun, Apr 12, 2009 at 9:19 PM, Bean <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:bean123ch@gmail.com">bean123ch@gmail.com</a>&gt;</span> wrote:<br><bloc=
kquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, =
204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hi,<br>
<br>
This patch allows you to load amd64 freebsd kernel directly, here is an exa=
mple:<br>
<br>
set root=3D(hd0,1,a)<br>
freebsd /boot/kernel/kernel<br>
freebsd_loadenv /boot/device.hints<br>
set FreeBSD.vfs.root.mountfrom=3Dufs:/dev/ad0s1a<br>
boot<br>
<br>
Test successfully on FreeBSD 7.1 amd64.<br>
<br>
--<br>
<font color=3D"#888888">Bean<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir=
 &#39;phcoder&#39; Serbinenko<br>

--0015174c17b4bdb0f90468fe7643--


