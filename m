Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvpjJ-0002X0-0m
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 05:23:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvpjG-0002VA-CZ
	for grub-devel@gnu.org; Mon, 20 Apr 2009 05:23:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvpjB-0002SK-QI
	for grub-devel@gnu.org; Mon, 20 Apr 2009 05:23:54 -0400
Received: from [199.232.76.173] (port=59190 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvpjB-0002SB-GV
	for grub-devel@gnu.org; Mon, 20 Apr 2009 05:23:49 -0400
Received: from wf-out-1314.google.com ([209.85.200.174]:7909)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LvpjB-0004oA-1z
	for grub-devel@gnu.org; Mon, 20 Apr 2009 05:23:49 -0400
Received: by wf-out-1314.google.com with SMTP id 23so1684135wfg.24
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 02:23:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=7qZ9Py3H3WlwDJMMJzSv0KOkiSDJigI/mW5WwHe2VI4=;
	b=DVpuaMEaFYz53ksKkm1X61qcIhQTwhVxNdp+vz9J4Zqa9M6VUoZUVvKyW+t297GD7F
	rP6WcyeDOwpSUrzHM9gzDfOTY1m7t5yePYI0sQ60ks54zNbPE3wGNfCGNpFFEe6NuSys
	8TjbYQFD6dE89jyZ6lgVbLzO5CUO1Y6BIuYEk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ooh2kosbaAnlhjSZVc6esKSUCIF2DzQSnZDTaFkFi4Dr/L7OKjGX3Bd6ZxeHsZPt7S
	Dqjhr3Q8A/RX0CH6+1uWRPnkkblwiD4GAu3yxNO/x+rF8oZsr6wdvJaQlOHRuwXQ8K15
	fq+ELFmqo0zXFVDa7wUiSvEPcrk0scZ8TE0EY=
MIME-Version: 1.0
Received: by 10.142.171.3 with SMTP id t3mr1248240wfe.320.1240219425647; Mon, 
	20 Apr 2009 02:23:45 -0700 (PDT)
In-Reply-To: <d7ead6de0904191617w28002ccex6397fccec305f182@mail.gmail.com>
References: <d7ead6de0904191617w28002ccex6397fccec305f182@mail.gmail.com>
Date: Mon, 20 Apr 2009 19:23:45 +1000
Message-ID: <48f46e890904200223o4f11e73au5935c15155df4a00@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd182644f2ec60467f916e5
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] gptsync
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
X-List-Received-Date: Mon, 20 Apr 2009 09:23:55 -0000

--000e0cd182644f2ec60467f916e5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,
Compiled with rev 2121, --with-platform=efi but got no gptsync module. It
could be a useful tool for macs, I would like to try it.

On Mon, Apr 20, 2009 at 9:17 AM, Vladimir Serbinenko <phcoder@gmail.com>wrote:

> Hello, this is a common way to boot non GPT-aware OS on GPT systems. For
> this protective MBR is replaced by a so-called hybrid mbr where first
> partition entry is a protective entry and the rest contains legal
> partitions. So here is the syntax:
> gptsync DISK [PARTITIONSPEC1] [PARTITIONSPEC2] [PARTITIONSPEC3]
> PARTITIONSPEC says which partitions have to be shown to legacy OS. It
> always begins with the partition number. Then optionally goes one of the
> following:
> nothing. Autodetect partition type, not active partition
> "+". Like preceding but make partition active
> "-TYPE". Use TYPE type as MBR partition type
> "+TYPE". Like preceding but make partition active
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Cros (pxw)

--000e0cd182644f2ec60467f916e5
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<div><br></div><div>Compiled with rev 2121, --with-platform=3Defi but go=
t no gptsync module. It could be a useful tool for macs, I would like to tr=
y it.=A0<br><br><div class=3D"gmail_quote">On Mon, Apr 20, 2009 at 9:17 AM,=
 Vladimir Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.=
com">phcoder@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;">Hello, this is a common way to boot non GPT=
-aware OS on GPT systems. For this protective MBR is replaced by a so-calle=
d hybrid mbr where first partition entry is a protective entry and the rest=
 contains legal partitions. So here is the syntax:<br>

gptsync DISK [PARTITIONSPEC1] [PARTITIONSPEC2] [PARTITIONSPEC3]<br>PARTITIO=
NSPEC says which partitions have to be shown to legacy OS. It always begins=
 with the partition number. Then optionally goes one of the following:<br>

nothing. Autodetect partition type, not active partition<br>&quot;+&quot;. =
Like preceding but make partition active<br>&quot;-TYPE&quot;. Use TYPE typ=
e as MBR partition type<br>&quot;+TYPE&quot;. Like preceding but make parti=
tion active<br>

<br><br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>
</div>

--000e0cd182644f2ec60467f916e5--


