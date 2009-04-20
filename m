Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lvwkj-0004co-Pz
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 12:53:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lvwki-0004cE-Fd
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:53:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lvwkd-0004aB-Gj
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:53:52 -0400
Received: from [199.232.76.173] (port=56320 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lvwkd-0004a6-AP
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:53:47 -0400
Received: from mx20.gnu.org ([199.232.41.8]:62505)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1Lvwkc-00013Y-4z
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:53:46 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LvwkX-0007So-0V
	for grub-devel@gnu.org; Mon, 20 Apr 2009 12:53:41 -0400
Received: by ewy4 with SMTP id 4so1875217ewy.42
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 09:53:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=A9UEuTBkjXRfVWKdrNeVAotGkFhfUW2XR8qOzQzPaoQ=;
	b=ohUK9HdthpxWhnCnMcl0zSbmBb6bUQ0lQpoQ2EmNom+KrV8qmf/HmHLQPWndPi5fqc
	jVQV0vbgrHSLllNa+IsucYdLmbEFn2T8eR3tX6xzVibecq03dKB6JyVQCOcw3pgSBwGd
	16O2Z+13j2HWYRNgH/f/Bxug2dq0iQYQjhj38=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ijOVr4BI24+ty0zjLSUii6guFyWEjE4OqPSBzrNt1vm3T/Yz2972V9M5EUwT/Oyk2K
	1n+krVicfOOf28UXMjcDfk6vhNm8BtGiwNTHOAM73PzxmLShFw8ahwe72R+xNlMSfR6B
	aa8jW5IInO984x7rUpbgqeU/dvFKTefh+dGqE=
MIME-Version: 1.0
Received: by 10.210.38.5 with SMTP id l5mr6048110ebl.25.1240246416007; Mon, 20 
	Apr 2009 09:53:36 -0700 (PDT)
In-Reply-To: <20090419.173031.143347517.davem@davemloft.net>
References: <20090419.173031.143347517.davem@davemloft.net>
Date: Mon, 20 Apr 2009 18:53:35 +0200
Message-ID: <d7ead6de0904200953u68a9d364x3556f35294530c66@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001517478be80f61b80467ff5fad
X-detected-kernel: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH]: grub: Partitions can start at zero.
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
X-List-Received-Date: Mon, 20 Apr 2009 16:53:52 -0000

--001517478be80f61b80467ff5fad
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Mon, Apr 20, 2009 at 2:30 AM, David Miller <davem@davemloft.net> wrote:

>
> With Sun partitions, individual partitions can start at disk
> address zero.  That's right, zero.
>
> This works because UFS and EXT{2,3,4} superblocks are offset
> far enough into the partition that it won't overwrite the
> disk label nor the boot block.
>
> I added an, arguably hackish, heuristic to handle this properly.
> Basically if the OS device name does not end in a digit we'll believe
> that a zero hdg.start value can be a partition.
>
> If anyone has a better way to handle this, let me know :-)
>
What about the way I proposed in thread on implementing nested partitions?

>
> 2009-04-19  David S. Miller  <davem@davemloft.net>
>
>        * util/hostdisk.c (device_is_wholedisk): New function.
>        (grub_util_biosdisk_get_grub_dev): Shortcut when hdg.start is
>        zero only if device_is_wholedisk() returns true.
> ---
>  util/hostdisk.c |   12 +++++++++++-
>  1 files changed, 11 insertions(+), 1 deletions(-)
>
> diff --git a/util/hostdisk.c b/util/hostdisk.c
> index aa41703..b55d7fe 100644
> --- a/util/hostdisk.c
> +++ b/util/hostdisk.c
> @@ -827,6 +827,16 @@ convert_system_partition_to_system_disk (const char
> *os_dev)
>  }
>
>  static int
> +device_is_wholedisk (const char *os_dev)
> +{
> +  int len = strlen (os_dev);
> +
> +  if (os_dev[len - 1] < '0' || os_dev[len - 1] > '9')
> +    return 1;
> +  return 0;
> +}
> +
> +static int
>  find_system_device (const char *os_dev)
>  {
>   int i;
> @@ -961,7 +971,7 @@ grub_util_biosdisk_get_grub_dev (const char *os_dev)
>
>     grub_util_info ("%s starts from %lu", os_dev, hdg.start);
>
> -    if (hdg.start == 0)
> +    if (hdg.start == 0 && device_is_wholedisk (os_dev))
>       return name;
>
>     grub_util_info ("opening the device %s", name);
> --
> 1.6.2.3
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001517478be80f61b80467ff5fad
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Mon, Apr 20, 2009 at 2:30 AM, David M=
iller <span dir=3D"ltr">&lt;<a href=3D"mailto:davem@davemloft.net">davem@da=
vemloft.net</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; =
padding-left: 1ex;">
<br>
With Sun partitions, individual partitions can start at disk<br>
address zero. =A0That&#39;s right, zero.<br>
<br>
This works because UFS and EXT{2,3,4} superblocks are offset<br>
far enough into the partition that it won&#39;t overwrite the<br>
disk label nor the boot block.<br>
<br>
I added an, arguably hackish, heuristic to handle this properly.<br>
Basically if the OS device name does not end in a digit we&#39;ll believe<b=
r>
that a zero hdg.start value can be a partition.<br>
<br>
If anyone has a better way to handle this, let me know :-)<br>
</blockquote><div>What about the way I proposed in thread on implementing n=
ested partitions? <br></div><blockquote class=3D"gmail_quote" style=3D"bord=
er-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-l=
eft: 1ex;">
<br>
2009-04-19 =A0David S. Miller =A0&lt;<a href=3D"mailto:davem@davemloft.net"=
>davem@davemloft.net</a>&gt;<br>
<br>
 =A0 =A0 =A0 =A0* util/hostdisk.c (device_is_wholedisk): New function.<br>
 =A0 =A0 =A0 =A0(grub_util_biosdisk_get_grub_dev): Shortcut when hdg.start =
is<br>
 =A0 =A0 =A0 =A0zero only if device_is_wholedisk() returns true.<br>
---<br>
=A0util/hostdisk.c | =A0 12 +++++++++++-<br>
=A01 files changed, 11 insertions(+), 1 deletions(-)<br>
<br>
diff --git a/util/hostdisk.c b/util/hostdisk.c<br>
index aa41703..b55d7fe 100644<br>
--- a/util/hostdisk.c<br>
+++ b/util/hostdisk.c<br>
@@ -827,6 +827,16 @@ convert_system_partition_to_system_disk (const char *o=
s_dev)<br>
=A0}<br>
<br>
=A0static int<br>
+device_is_wholedisk (const char *os_dev)<br>
+{<br>
+ =A0int len =3D strlen (os_dev);<br>
+<br>
+ =A0if (os_dev[len - 1] &lt; &#39;0&#39; || os_dev[len - 1] &gt; &#39;9&#3=
9;)<br>
+ =A0 =A0return 1;<br>
+ =A0return 0;<br>
+}<br>
+<br>
+static int<br>
=A0find_system_device (const char *os_dev)<br>
=A0{<br>
 =A0 int i;<br>
@@ -961,7 +971,7 @@ grub_util_biosdisk_get_grub_dev (const char *os_dev)<br=
>
<br>
 =A0 =A0 grub_util_info (&quot;%s starts from %lu&quot;, os_dev, hdg.start)=
;<br>
<br>
- =A0 =A0if (hdg.start =3D=3D 0)<br>
+ =A0 =A0if (hdg.start =3D=3D 0 &amp;&amp; device_is_wholedisk (os_dev))<br=
>
 =A0 =A0 =A0 return name;<br>
<br>
 =A0 =A0 grub_util_info (&quot;opening the device %s&quot;, name);<br>
--<br>
1.6.2.3<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--001517478be80f61b80467ff5fad--


