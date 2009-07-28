Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVtwA-0001eW-O3
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:10:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVtw9-0001dQ-1S
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:10:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVtw4-0001bK-Dr
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:10:16 -0400
Received: from [199.232.76.173] (port=48830 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVtw4-0001bE-90
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:10:12 -0400
Received: from mx20.gnu.org ([199.232.41.8]:4051)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MVtw3-0004Ya-RY
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:10:12 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVtw1-0001w6-Ai
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:10:10 -0400
Received: by fxm17 with SMTP id 17so416526fxm.42
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 14:10:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=N7vdG4lHouDhGTgr718JVltaX4C+rTGsDgw5Iv0rpss=;
	b=i9wIcdxqUEWjzASK40AIz+lUus4QmSvj8is3algyey/oDFtH8ngDx3RuhIPbEiHtZD
	XsANVgdduWq7EePrLz/S845B+0W8jCnobLTo1sRQB609m2Yqxpw/gNLq8HeYxnHwqGtt
	v7KX20Cu8qiDieJzAZNSMoQl+EHmLPXmdYSpo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NROe5mS96WpZzheNWC8Lj1aIdXBvBLExr/Qpoiq4gl/eJXFVvVNV70odNZ1jP+H97+
	KKOnVi3xRqqQFSG1vekSD/99VFMl7NMGVvN9mKzz26Ud1Q8NEGg4//jUBWsgLuzECtbJ
	O2HdCxNDYCmMmPy7foHqZvA2AMfaj/upHE72w=
MIME-Version: 1.0
Received: by 10.204.60.133 with SMTP id p5mr4700721bkh.143.1248815407762; Tue, 
	28 Jul 2009 14:10:07 -0700 (PDT)
In-Reply-To: <20090728181657.GL32726@thorin>
References: <d7ead6de0907280340i14dde52dtc99a91ca2729f6a3@mail.gmail.com>
	<20090728181657.GL32726@thorin>
Date: Tue, 28 Jul 2009 23:10:07 +0200
Message-ID: <d7ead6de0907281410y584535g9d8bfdc464b51701@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Support Apple partition map with sector size different 
	from 512 bytes.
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
X-List-Received-Date: Tue, 28 Jul 2009 21:10:17 -0000

On Tue, Jul 28, 2009 at 8:16 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Tue, Jul 28, 2009 at 12:40:32PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> --- a/partmap/apple.c
>> +++ b/partmap/apple.c
>> @@ -30,6 +30,7 @@ struct grub_apple_header
>> =A0 =A0/* The magic number to identify the partition map, it should have
>> =A0 =A0 =A0 the value `0x4552'. =A0*/
>> =A0 =A0grub_uint16_t magic;
>> + =A0grub_uint16_t blocksize;
>> =A0};
>
> Did you confirm that the presence of this member is not version-dependant=
?
>
I read about it in a pretty old document
http://developer.apple.com/documentation/mac/Devices/Devices-121.html.
I will do further research as time permits
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


