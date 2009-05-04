Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0yRQ-0007Gq-Mr
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 09:42:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0yRM-0007Cq-S1
	for grub-devel@gnu.org; Mon, 04 May 2009 09:42:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0yRI-000767-Ro
	for grub-devel@gnu.org; Mon, 04 May 2009 09:42:40 -0400
Received: from [199.232.76.173] (port=38772 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0yRI-00075Z-Kh
	for grub-devel@gnu.org; Mon, 04 May 2009 09:42:36 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:39215)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0yRI-00007W-0t
	for grub-devel@gnu.org; Mon, 04 May 2009 09:42:36 -0400
Received: by ewy6 with SMTP id 6so4047233ewy.42
	for <grub-devel@gnu.org>; Mon, 04 May 2009 06:42:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Sh0p+Al+EV7MZjIi5iqHAqZhEv7DEdA7b2xtQFW/xEw=;
	b=rD6gMXf7JNDOxja9yR8mK825CJw0A5EySiJS0itQlO8GRPHH6T/LYaB19is/32UUvT
	oc91145ir+He5DBtdZSWJE1qNzw2EgnekWRLrG59BaZQIE6tgthnWVRfVO6GqkOlZTQS
	+gCaoWgJMy5bREw5A4dlffVc7uv63YZN0JAX0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=slBU1SKokaHI+eFS7Hkok8cilgp3nO3gpBYE2+tFWVyGnwo7A/6VkE/y3q+c6ZJLLD
	tT5ZN5xrqg+i1EPyZtfj7Ib8wOCLusVAwGhgoOZNSQTfmwOWh3Nh0vD9zTm7Zy43aGqg
	xYTC/GEBALQNGUulZCEHdNOaL4hO7jYUlAIp0=
MIME-Version: 1.0
Received: by 10.210.30.1 with SMTP id d1mr2821853ebd.58.1241444555185; Mon, 04 
	May 2009 06:42:35 -0700 (PDT)
In-Reply-To: <7abf96460905040527v137c12f9q828704a32dc5b028@mail.gmail.com>
References: <20090415185854.25415b00@debian> <20090502114058.GD28362@thorin>
	<7abf96460905021747g53730073m39daf797e9c5b98@mail.gmail.com>
	<20090503162856.GA22078@thorin>
	<7abf96460905040527v137c12f9q828704a32dc5b028@mail.gmail.com>
Date: Mon, 4 May 2009 15:42:35 +0200
Message-ID: <d7ead6de0905040642q56329f29x3b3242d4f3816043@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174bdea0b85fc1046916554c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: truecrypt support in grub ?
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
X-List-Received-Date: Mon, 04 May 2009 13:42:41 -0000

--0015174bdea0b85fc1046916554c
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Mon, May 4, 2009 at 2:27 PM, Chip Panarchy <forumanarchy@gmail.com>wrote:

> So I've got to use LUKS & FreeOTFE?
>
FreeOTFE has a function which allows reading sectors from a device without
authentication. This way the whole application security is blown away (not
like the were a big deal of it, it's windows).  I informed Sarah Dean that
because of this function FreeOTFE is an application which destroys the
security instead of enhancing it. However it looks like she doesn't
understand the gravity of the problem and assumes only a threat of laptop
steal and not much more common threats like viruses or trojans (it is
windows, he-he)

>
> Seems a little hard... seeing as the different file-systems I need to
> encrypt, including;
>
> Ext3, HFS+, Ext4, NTFS, UFS2 & ZFS
>
You can encrypt any FS with any full-disk-encryption. The encryption doesn't
care what you put on it.

>
> Any other drive encryption tools you'd like to suggest, or should I
> stick to TrueCrypt (will start using it once all my OSs are working
> together)
>
 What you say is quite out of sync with reality. I don't know any program
able to boot two different OSes encrypted with it. (I don't speak about
reading volumes, I speak about booting). Additionally such a setup is less
secure than encrypting every OS separately since if one OS is compomised
it's somewhat contained (not entirely true actually). AFAIK till date noone
was able to boot Darwin or OSX from encrypted volume.
But encrypting every OS on a harddrive is really an overkill. Remember that
encryption only addresses a small set of threats all of them involving
physical access to your hardware. It's not like some marketing employes who
make the people believe that pronouncing the word AES three times a day
makes your computer secure. I doubt that you use more than one or at most
two OSes for regular data work. I suppose the rest is just your experimental
OSes. Encrypting experimental OS is just more headache and waste of
resources. The setup I recommend is:
GPT-partitioned disk:
-BIOS or EFI boot partition holding embeded part of grub or grub.efi
 BIOS partition is typically 1 MiB in size. EFI partition is typically
100MiB in size (but 10 MiB should be enough)
-GRUB /boot partition holding grub modules and linux kernels and initrds.
Optionally also holding information related to booting of other OSes
-Linux root, swap and home on lvm on luks
-Optionally a FAT partition used to transfer data between OSes
-Experimental OSes

And please next time inform yourself before suggesting any feature requests.
Best feature request is the one containing a patch with it. Second best is
the one containing detailed info with it

Anyway this discussion goes away from grub so please don't continue it here.

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174bdea0b85fc1046916554c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Mon, May 4, 2009 at 2:27 PM, Chip Pan=
archy <span dir=3D"ltr">&lt;<a href=3D"mailto:forumanarchy@gmail.com">forum=
anarchy@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote=
" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0=
.8ex; padding-left: 1ex;">
So I&#39;ve got to use LUKS &amp; FreeOTFE?<br>
</blockquote><div>FreeOTFE has a function which allows reading sectors from=
 a device without authentication. This way the whole application security i=
s blown away (not like the were a big deal of it, it&#39;s windows).=A0 I i=
nformed Sarah Dean that because of this function FreeOTFE is an application=
 which destroys the security instead of enhancing it. However it looks like=
 she doesn&#39;t understand the gravity of the problem and assumes only a t=
hreat of laptop steal and not much more common threats like viruses or troj=
ans (it is windows, he-he)<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
Seems a little hard... seeing as the different file-systems I need to<br>
encrypt, including;<br>
<br>
Ext3, HFS+, Ext4, NTFS, UFS2 &amp; ZFS<br>
</blockquote><div>You can encrypt any FS with any full-disk-encryption. The=
 encryption doesn&#39;t care what you put on it. <br></div><blockquote clas=
s=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margi=
n: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
Any other drive encryption tools you&#39;d like to suggest, or should I<br>
stick to TrueCrypt (will start using it once all my OSs are working<br>
together)<br>
<div><div></div><div class=3D"h5"></div></div></blockquote><div>=A0What you=
 say is quite out of sync with reality. I don&#39;t know any program able t=
o boot two different OSes encrypted with it. (I don&#39;t speak about readi=
ng volumes, I speak about booting). Additionally such a setup is less secur=
e than encrypting every OS separately since if one OS is compomised it&#39;=
s somewhat contained (not entirely true actually). AFAIK till date noone wa=
s able to boot Darwin or OSX from encrypted volume.<br>
But encrypting every OS on a harddrive is really an overkill. Remember that=
 encryption only addresses a small set of threats all of them involving phy=
sical access to your hardware. It&#39;s not like some marketing employes wh=
o make the people believe that pronouncing the word AES three times a day m=
akes your computer secure. I doubt that you use more than one or at most tw=
o OSes for regular data work. I suppose the rest is just your experimental =
OSes. Encrypting experimental OS is just more headache and waste of resourc=
es. The setup I recommend is:<br>
GPT-partitioned disk:<br>-BIOS or EFI boot partition holding embeded part o=
f grub or grub.efi<br>=A0BIOS partition is typically 1 MiB in size. EFI par=
tition is typically 100MiB in size (but 10 MiB should be enough)<br>-GRUB /=
boot partition holding grub modules and linux kernels and initrds. Optional=
ly also holding information related to booting of other OSes<br>
-Linux root, swap and home on lvm on luks<br>-Optionally a FAT partition us=
ed to transfer data between OSes<br>-Experimental OSes<br></div></div><br>A=
nd please next time inform yourself before suggesting any feature requests.=
 Best feature request is the one containing a patch with it. Second best is=
 the one containing detailed info with it<br>
<br>Anyway this discussion goes away from grub so please don&#39;t continue=
 it here.<br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39;=
 Serbinenko<br>

--0015174bdea0b85fc1046916554c--


