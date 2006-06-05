Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FnL0W-0006lZ-P2
	for mharc-grub-devel@gnu.org; Mon, 05 Jun 2006 15:45:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FnL0U-0006jR-Rp
	for grub-devel@gnu.org; Mon, 05 Jun 2006 15:44:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FnL0T-0006hm-GO
	for grub-devel@gnu.org; Mon, 05 Jun 2006 15:44:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FnL0T-0006hP-3Q
	for grub-devel@gnu.org; Mon, 05 Jun 2006 15:44:57 -0400
Received: from [64.233.184.236] (helo=wr-out-0506.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FnL7g-0002P0-3j
	for grub-devel@gnu.org; Mon, 05 Jun 2006 15:52:24 -0400
Received: by wr-out-0506.google.com with SMTP id 69so1536766wri
	for <grub-devel@gnu.org>; Mon, 05 Jun 2006 12:44:56 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=Hmm8uvz5SnUbMQ6e2DROLJE6L0odaaL4tjrp5SuZ8xVQnI4zPqjNMD6FhnuuNHulNm+7g2jKJGtWmDY8cgft3U35eVO9bPTrAYFUHHpcnc5YRqoffvRhsLv2NEisxS/JwaHJTxY4H4EHqwAUj+xckbgbW+xsu4PLeH++8UDf0SM=
Received: by 10.65.185.17 with SMTP id m17mr3664433qbp;
	Mon, 05 Jun 2006 12:44:54 -0700 (PDT)
Received: by 10.64.49.17 with HTTP; Mon, 5 Jun 2006 12:44:54 -0700 (PDT)
Message-ID: <5876e7e80606051244r2ae6a105q43027d142c159a9c@mail.gmail.com>
Date: Mon, 5 Jun 2006 14:44:54 -0500
From: "=?ISO-8859-1?Q?Jes=FAs_Velazquez?=" <jesus.velazquez@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_7059_28929584.1149536694770"
Subject: Re: Initrd file not loaded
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
X-List-Received-Date: Mon, 05 Jun 2006 19:44:59 -0000

------=_Part_7059_28929584.1149536694770
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi:

I posted an issue loading the initrd file in a Xeon Platform, the
problem was the following:

>On Wednesday 31 May 2006 03:18, Jes=FAs Velazquez wrote:
>>*  We are trying to use Grub2 for booting RedHat Enterprise Linux 4 updat=
e 2
*
>>*  on Xeon Platforms. But, we found that the initrd file is not
loaded by grub*
>>*  and the kernel can't mount /. The linux kernel doesn't recognize the b=
oot*
>>* disk and It dies.
*

>Please describe how you boot the linux.

>Thanks,
>Okuji


We found the following misbehavior:

In the function grub_rescue_cmd_initrd (at file loader/i386/pc/linux.c), th=
e
following lines of code (lines 335-336)

 if (!linux_mem_size && linux_mem_size < addr_max)
    addr_max =3D linux_mem_size;

Setup the addr_max to linux_mem_size when "mem=3D" option is not specified.=
 I
mean the condition is inverted. That means
that if somebody doesn't specify the "mem=3D" option, linux_mem_size is 0 a=
nd
addr_max =3D linux_mem_size. If we remove
the inverted condition (!linux_mem_size), the initrd file is loaded without
any problem, and the system boots ok. We think that
the logic of this condition is if someone specifies the "mem=3D" option we
need to adjust the addr_max variable to point to the upper memory boundary,
right?

We are working with a 8-Way Xeon Platform with 8GB of memory. The weird
thing is that the original code works without any issues on Desktop
configurations (< 4GB of memory). We also forced addr_max to
GRUB_LINUX_INITRD_MAX_ADDRESS (lines 324-329 at file
loader/i386/pc/linux.c).

#if 0
  if (grub_le_to_cpu16 (lh->version) >=3D 0x0203)
    addr_max =3D grub_cpu_to_le32 (lh->initrd_addr_max);
#else
    addr_max =3D GRUB_LINUX_INITRD_MAX_ADDRESS;
#endif

We have 8 GB of memory (4G available for protected mode), so we don't bothe=
r
about it, we have enough memory.

Regards,

Jesus & Oscar

------=_Part_7059_28929584.1149536694770
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<pre>Hi:<br><br>I posted an issue loading the initrd file in a Xeon Platfor=
m, the problem was the following:<br><br>&gt;On Wednesday 31 May 2006 03:18=
, Jes=FAs Velazquez wrote:<br>&gt;&gt;<i>  We are trying to use Grub2 for b=
ooting RedHat Enterprise Linux 4 update 2
<br></i><br>&gt;&gt;<i>  on Xeon Platforms. But, we found that the initrd f=
ile is not loaded by grub</i><br>&gt;&gt;<i>  and the kernel can't mount /.=
 The linux kernel doesn't recognize the boot</i><br>&gt;&gt;<i> disk and It=
 dies.
<br></i><br><br>&gt;Please describe how you boot the linux.<br><br>&gt;Than=
ks,<br>&gt;Okuji</pre><br>We found the following misbehavior:<br><br>In the=
 function grub_rescue_cmd_initrd (at file loader/i386/pc/linux.c), the foll=
owing lines of code (lines 335-336)
<br>&nbsp;<br>&nbsp;if (!linux_mem_size &amp;&amp; linux_mem_size &lt; addr=
_max)<br>&nbsp;&nbsp;&nbsp; addr_max =3D linux_mem_size;<br><br>Setup the a=
ddr_max to linux_mem_size when &quot;mem=3D&quot; option is not specified. =
I mean the condition is inverted. That means
<br>that if somebody doesn't specify the &quot;mem=3D&quot; option, linux_m=
em_size is 0 and addr_max =3D linux_mem_size. If we remove<br>the inverted =
condition (!linux_mem_size), the initrd file is loaded without any problem,=
 and the system boots ok. We think that
<br>the logic of this condition is if someone specifies the &quot;mem=3D&qu=
ot; option we need to adjust the addr_max variable to point to the upper me=
mory boundary, right?<br><br>We are working with a 8-Way Xeon Platform with=
 8GB of memory. The weird thing is that the original code works without any=
 issues on Desktop=20
configurations (&lt; 4GB of memory). We also forced addr_max to GRUB_LINUX_=
INITRD_MAX_ADDRESS (lines 324-329 at file loader/i386/pc/linux.c).<br><br>#=
if 0<br>&nbsp; if (grub_le_to_cpu16 (lh-&gt;version) &gt;=3D 0x0203)<br>&nb=
sp;&nbsp;&nbsp; addr_max =3D grub_cpu_to_le32 (lh-&gt;initrd_addr_max);
<br>
#else<br>&nbsp;&nbsp;&nbsp; addr_max =3D GRUB_LINUX_INITRD_MAX_ADDRESS;<br>=
#endif<br><br>We have 8 GB of memory (4G available for protected mode), so =
we don't bother about it, we have enough memory.<br><br>Regards,<br><br>Jes=
us &amp; Oscar
<br>

------=_Part_7059_28929584.1149536694770--


