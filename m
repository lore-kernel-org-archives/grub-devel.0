Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qr7nh-0001IY-U7
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2011 08:22:21 -0400
Received: from eggs.gnu.org ([140.186.70.92]:37193)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Qr7na-0001Hz-Nm
	for grub-devel@gnu.org; Wed, 10 Aug 2011 08:22:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Qr7nU-0003ZD-St
	for grub-devel@gnu.org; Wed, 10 Aug 2011 08:22:14 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:47512)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Qr7nU-0003Z9-P9
	for grub-devel@gnu.org; Wed, 10 Aug 2011 08:22:08 -0400
Received: by gxk23 with SMTP id 23so680203gxk.0
	for <grub-devel@gnu.org>; Wed, 10 Aug 2011 05:22:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PGVZCzWQvFB+Ld/iehe1ecKl3n7sQCWpx4697wNx/HM=;
	b=YZdZtPQJyD+rsRgannqHNN0ukDDGuMgHW6hc9WkzaTUPDcHHbccZ1LfZJHcQmT2yhp
	r/vgZWzGjXD1JlgN/65wdrgOAnw3GTCgnKdkTFPep+R+LMoxY6ExHuiCb6MllreHd7ae
	HMozFZU7lXha+/x3rntVk9eVavEhp74X8aTjg=
MIME-Version: 1.0
Received: by 10.42.147.65 with SMTP id m1mr8853411icv.46.1312978928161; Wed,
	10 Aug 2011 05:22:08 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.43.45.134 with HTTP; Wed, 10 Aug 2011 05:22:08 -0700 (PDT)
In-Reply-To: <BF30CF1B-0621-4355-8006-CBAD85C0CD88@gmail.com>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXNKngwxUDVVX3QDY8W7gqJNYWOphhGXi2ABqVSWLPjseg@mail.gmail.com>
	<BF30CF1B-0621-4355-8006-CBAD85C0CD88@gmail.com>
Date: Wed, 10 Aug 2011 14:22:08 +0200
X-Google-Sender-Auth: NVYiSNfXBYck2MCgSkfid5lPhEQ
Message-ID: <CAOfDtXOhVxKFUFXYBQ7ZZrzLG1sj1Z0y+u9kPf0VtnP4_X+3tA@mail.gmail.com>
Subject: Re: getroot for ZFS without libzfs?
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 Aug 2011 12:22:20 -0000

2011/8/9 Zachary Bedell <pendorbound@gmail.com>:
> You'd need to look at all the raw devices to begin with and see which if =
any has a ZFS label

Yes, but how do you know this is the label you wanted?  Consider the
case where there's more than one pool with this name.

>> The other API that is available to us is /dev/zfs. =C2=A0But is that dev=
ice
>> meant to be used directly? =C2=A0How stable is this interface?
>
> /dev/zfs is probably less stable than libzfs

Then I wouldn't use /dev/zfs.  The less stable and standard is the ZFS
API GRUB uses, the more likely is that one can argue it doesn't fall
under the "system library" exception.

Directly accessing on-disk structures is entirely different, since a
data structure itself can't be copyrighted.

> My reasons for looking at other options were primarily GPL driven, but gi=
ven that's not an issue, it's probably moot for now. =C2=A0It might be slig=
htly more elegant to use pure Grub code given that all of the underlying fu=
nctionality is there already,

I agree.  But I'm still concerned about the technical problems.

--=20
Robert Millan

