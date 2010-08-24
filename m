Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OnrGB-00041e-4r
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 07:01:43 -0400
Received: from [140.186.70.92] (port=46679 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OnrG5-0003zH-HD
	for grub-devel@gnu.org; Tue, 24 Aug 2010 07:01:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnrG4-00058S-9D
	for grub-devel@gnu.org; Tue, 24 Aug 2010 07:01:37 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:42107)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnrG4-00058G-4V
	for grub-devel@gnu.org; Tue, 24 Aug 2010 07:01:36 -0400
Received: by wwd20 with SMTP id 20so1268842wwd.0
	for <grub-devel@gnu.org>; Tue, 24 Aug 2010 04:01:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=xiQZkK7+R5W3VxNBSTHXdyaFTKmsYCEyS7TYZk0PewU=;
	b=sDkiCkfOxmuFY93RCyU2q+myN0TnyAUkkY6FQoqIWZaSToOA2t1BjPflRoZlhEpCTy
	tggY/y20Dpcd0hAppFCER7W0nIjwhIrbcv/4+uXU77w9BADdAizV0r4jm0u3IfaRYfoK
	k+7kg8OpoGeZsWJS1/cujSEQ86Dme3zypSUg0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=aqVh8mp0Hw8Ap353Rebz/innN5tYbALbsXrcXqsV30gcSOerqQYe814fg6VndgJK9l
	7MMIhAGT5FbE+0j0o+aRFQmlKms2BY/J7azpjb8HLGTt19AYtWaIatG/4QBqkdp5jwZA
	V38DAfF+3BjeZRBh0AKaBe3udxuLgeCPVljeM=
Received: by 10.227.130.31 with SMTP id q31mr5558998wbs.179.1282647695221;
	Tue, 24 Aug 2010 04:01:35 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Tue, 24 Aug 2010 04:01:14 -0700 (PDT)
In-Reply-To: <20100824105447.GY21862@riva.ucam.org>
References: <AANLkTik3JNoyx=PFgJZyJTWzParZOmF7+TDnAWRn1hRd@mail.gmail.com>
	<AANLkTinKiF0fjx8S5Wvjz0KLiKW9uwFLpChLXLmL7ui9@mail.gmail.com>
	<AANLkTikn-inWp0DakoDxasUnHc2Y5tTML0NJFBa6GmT6@mail.gmail.com>
	<20100824105447.GY21862@riva.ucam.org>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 24 Aug 2010 16:31:14 +0530
Message-ID: <AANLkTi=05-O8gp8GY0ByirUMdJb44FtAS3Nz_Zb3T-TR@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Automake build system merge into mainline
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Aug 2010 11:01:41 -0000

On Tue, Aug 24, 2010 at 16:24, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Tue, Aug 24, 2010 at 03:40:42PM +0530, KESHAV P.R. wrote:
>> On Tue, Aug 24, 2010 at 13:02, BVK Chaitanya <bvk.groups@gmail.com> wrot=
e:
>> > On Tue, Aug 24, 2010 at 12:08 PM, KESHAV P.R. <skodabenz@gmail.com> wr=
ote:
>> >> Is it possible to include btrfs
>> >> http://lists.gnu.org/archive/html/grub-devel/2010-08/msg00020.html in
>> >> grub-extras atleast untill the GPL version issues are sorted out.
>> >> Please include config support for x86_64-efi also. Thank you.
>> >
>> > I assume you mean, grub-extras with x86_64-efi platform and yes i will=
.
>>
>> I want btrfs support
>> https://code.launchpad.net/~csurbhi/btrfs-grub2/btrfs-grub2 or
>> grub-devel patches to be integrated into grub-extras for the time
>> being,
>
> You can't just ignore legal issues like that. =C2=A0We can't do this unti=
l
> the legal issues are resolved.
>

I am sorry, but I am not well versed with all the legal issues
concerning licenses. But that was the main reason you guys created
grub-extras, because of licensing issues right. Thats also the reason
why zfs is in grub-extras instead of being in the main repo, because
of CDDL license.

> (I'd love to, since Surbhi is a colleague of mine and she's worked hard
> on this, but we would be in breach of various people's licences by doing
> so without permission.)
>
> --
> Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [=
cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

