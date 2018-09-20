Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g34fs-0002yw-Vv
	for mharc-grub-devel@gnu.org; Thu, 20 Sep 2018 15:31:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46228)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <micah.parrish@hpe.com>) id 1g34fq-0002yi-R7
	for grub-devel@gnu.org; Thu, 20 Sep 2018 15:31:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <micah.parrish@hpe.com>) id 1g34fm-0003Mq-Pj
	for grub-devel@gnu.org; Thu, 20 Sep 2018 15:31:38 -0400
Received: from g2t2354.austin.hpe.com ([15.233.44.27]:37059)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <micah.parrish@hpe.com>)
	id 1g34fm-0003LR-E2
	for grub-devel@gnu.org; Thu, 20 Sep 2018 15:31:34 -0400
Received: from [0.0.0.0] (cce02cs4046-fa12.houston.hp.com [16.85.88.24])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by g2t2354.austin.hpe.com (Postfix) with ESMTPS id E997BBE
	for <grub-devel@gnu.org>; Thu, 20 Sep 2018 19:31:32 +0000 (UTC)
Subject: Re: efinet SNP issue affects iscsi boot
To: grub-devel@gnu.org
References: <mailman.6307.1537451267.1283.grub-devel@gnu.org>
From: Micah Parrish <micah.parrish@hpe.com>
Message-ID: <7bb603cb-646c-53ac-5a4a-8186ed68bd81@hpe.com>
Date: Thu, 20 Sep 2018 13:26:47 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.9.1
MIME-Version: 1.0
In-Reply-To: <mailman.6307.1537451267.1283.grub-devel@gnu.org>
Content-Type: multipart/alternative;
	boundary="------------20966D9A8D1E55640219AD0D"
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.233.44.27
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Sep 2018 19:31:40 -0000

This is a multi-part message in MIME format.
--------------20966D9A8D1E55640219AD0D
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable



On 09/20/2018 07:47 AM, grub-devel-request@gnu.org wrote:
> On Thu, Sep 20, 2018 at 06:38:07PM +0800, Michael Chang wrote:
>> On Thu, Sep 13, 2018 at 06:06:15PM -0600, Micah Parrish wrote:
>>> Hi, new subscriber here.? We have a problem with Grub 2 and its use o=
f SNP
>>> instead of MNP.? Our UEFI driver for a network card parses the releva=
nt DHCP
>>> options for iSCSI boot, generates an iBFT table, then gets closed by =
Grub
>>> when it opens the SNP interface. The driver removes the iBFT table as=
 part
>>> of normal unload cleanup.? I think this should happen with the Tianoc=
ore
>>> UEFI reference driver as well.? The problem is often masked or does n=
ot
>>> occur when there are multiple network ports enabled.? It occurs with =
several
>>> different vendors NICs.
>>>
>>> Possible solutions I see:
>>>
>>> 1. Grub parses the DHCP options and creates its own iBFT.
>>>
>>> 2. Grub copies the already generated iBFT before destroying the inter=
face.
>>>
>>> 3. Grub opens the network interface MNP instead of SNP.
>>>
>>> Although I am a neophyte at grub and UEFI development, I would like t=
o start
>>> a discussion on possible solutions.? Has anyone else seen this?
>> For possible solution 3, I managed to work out patch to use MNP but is=
 not
>> polished, although it survived my testing. If you don't mind and willi=
ng to
>> give it go I will post it here as RFC patch for review.
> That would be perfect. However, there are a few things worth mentioning=
 here.
>
> The issue is never ending story. So, please look for relevant discussio=
ns
> in grub-devel archives and take them into account if it is possible/mak=
e sense.
> If you have any difficulties with finding them drop me a line.
>
> Please do not drop SNP driver. I think that we should make MNP driver a=
 new
> default and SNP should stay as a backup. Just in case.
>
> Additionally, a few days ago I have started looking for people interest=
ed
> in the project. There are some. Hence, if you are going to take a stab =
at
> it I will ask them to do some reviews of your work. I will drop you the=
ir
> emails if they are happy to do so.

Thank you for the context.=C2=A0 I read through the archives, searching f=
or=20
SNP.=C2=A0 I'm willing to test whatever we come up with.

I also read through the efinet.c from OpenSolaris.=C2=A0 It is quite=20
different from the current SNP efinet.c, since it uses a ring buffer and=20
filters.=C2=A0 I assume a naive switch over to MNP might run into the sam=
e=20
lost packet problem seen before.=C2=A0 Was it seen across many platforms,=
 or=20
specific to a few?

-Micah



--------------20966D9A8D1E55640219AD0D
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dutf=
-8">
  </head>
  <body text=3D"#000000" bgcolor=3D"#FFFFFF">
    <p><br>
    </p>
    <br>
    <div class=3D"moz-cite-prefix">On 09/20/2018 07:47 AM,
      <a class=3D"moz-txt-link-abbreviated" href=3D"mailto:grub-devel-req=
uest@gnu.org">grub-devel-request@gnu.org</a> wrote:<br>
    </div>
    <blockquote type=3D"cite"
      cite=3D"mid:mailman.6307.1537451267.1283.grub-devel@gnu.org">
      <pre wrap=3D"">On Thu, Sep 20, 2018 at 06:38:07PM +0800, Michael Ch=
ang wrote:
</pre>
      <blockquote type=3D"cite" style=3D"color: #000000;">
        <pre wrap=3D"">On Thu, Sep 13, 2018 at 06:06:15PM -0600, Micah Pa=
rrish wrote:
</pre>
        <blockquote type=3D"cite" style=3D"color: #000000;">
          <pre wrap=3D"">Hi, new subscriber here.? We have a problem with=
 Grub 2 and its use of SNP
instead of MNP.? Our UEFI driver for a network card parses the relevant D=
HCP
options for iSCSI boot, generates an iBFT table, then gets closed by Grub
when it opens the SNP interface. The driver removes the iBFT table as par=
t
of normal unload cleanup.? I think this should happen with the Tianocore
UEFI reference driver as well.? The problem is often masked or does not
occur when there are multiple network ports enabled.? It occurs with seve=
ral
different vendors NICs.

Possible solutions I see:

1. Grub parses the DHCP options and creates its own iBFT.

2. Grub copies the already generated iBFT before destroying the interface=
.

3. Grub opens the network interface MNP instead of SNP.

Although I am a neophyte at grub and UEFI development, I would like to st=
art
a discussion on possible solutions.? Has anyone else seen this?
</pre>
        </blockquote>
        <pre wrap=3D"">For possible solution 3, I managed to work out pat=
ch to use MNP but is not
polished, although it survived my testing. If you don't mind and willing =
to
give it go I will post it here as RFC patch for review.
</pre>
      </blockquote>
      <pre wrap=3D"">That would be perfect. However, there are a few thin=
gs worth mentioning here.

The issue is never ending story. So, please look for relevant discussions
in grub-devel archives and take them into account if it is possible/make =
sense.
If you have any difficulties with finding them drop me a line.

Please do not drop SNP driver. I think that we should make MNP driver a n=
ew
default and SNP should stay as a backup. Just in case.

Additionally, a few days ago I have started looking for people interested
in the project. There are some. Hence, if you are going to take a stab at
it I will ask them to do some reviews of your work. I will drop you their
emails if they are happy to do so.
</pre>
    </blockquote>
    <br>
    Thank you for the context.=C2=A0 I read through the archives, searchi=
ng
    for SNP.=C2=A0 I'm willing to test whatever we come up with.=C2=A0 <b=
r>
    <br>
    I also read through the efinet.c from OpenSolaris.=C2=A0 It is quite
    different from the current SNP efinet.c, since it uses a ring buffer
    and filters.=C2=A0 I assume a naive switch over to MNP might run into=
 the
    same lost packet problem seen before.=C2=A0 Was it seen across many
    platforms, or specific to a few?<br>
    <br>
    -Micah<br>
    <br>
    <br>
  </body>
</html>

--------------20966D9A8D1E55640219AD0D--

