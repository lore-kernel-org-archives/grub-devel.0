Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWX5i-00081d-20
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 09:26:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWX5g-00080t-LK
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:26:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWX5f-000808-4y
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:26:28 -0500
Received: from [199.232.76.173] (port=34483 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWX5f-0007zz-05
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:26:27 -0500
Received: from fg-out-1718.google.com ([72.14.220.155]:17750)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWX5e-0002GS-JE
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:26:26 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1169256fgb.30
	for <grub-devel@gnu.org>; Mon, 09 Feb 2009 06:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=CYTJ7SHfOgyHSw1thLY3M2O+KSXTJ2EQhhw/oN5cpGg=;
	b=Qd4ydpkluepCJaz6krWHnf4FFjzP6OaI9KslSSLqGtdwsm7lmpb3I/j3ftdinA1moN
	xeWr0huimSjC/zmed5CYSFoonlPatCTdEGLpR/LaC5sxsfLkN+UwLcbfwzp/DAS6OVP7
	pMgjWieuBCDthpz3ECZxkrm6vwySWJwNRZHG8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=CQBa6ga0IBivXD96QoY/MufejsBFL5Niiu8ISYMp5uZtqdjUfNgGCqmNQ8nfgYC2j5
	JHyYTKMiArUrPPW8ANBGm/tb4Q2U36mFyt9RayyUlRxxV/+vbOkOyTentC6dYvPJAbLw
	WdCqh4s3vLh8e3uIjLqdn5ouiCBRe0B+KY7Ac=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.4.2 with SMTP id 2mr2744068fgd.50.1234189585097; Mon, 09 
	Feb 2009 06:26:25 -0800 (PST)
In-Reply-To: <20090209141234.GE4394@thorin>
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
	<acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
	<20090209141234.GE4394@thorin>
Date: Mon, 9 Feb 2009 15:26:25 +0100
X-Google-Sender-Auth: 20007be6ed6825d4
Message-ID: <acc911d90902090626h5677d9bbv7c2bfe7758b1e33f@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.efi x86_64 on Apple 64bit efi models - status of testing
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
X-List-Received-Date: Mon, 09 Feb 2009 14:26:28 -0000

Mmm, I was under the impression I should test at_keyboard. However now
this doesn't seem to make much sense. So usb_keyboard is not loaded
automatically or is it?

On Mon, Feb 9, 2009 at 3:12 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Feb 09, 2009 at 01:38:49PM +0100, step21 wrote:
>> Keyboard and usb in general is already an issue. For example the
>> keyboard in the air, and probably in all macs is connected through
>> usb, which so far seems to mean it for example does not work with a
>> new module calle "at_keyboard" which should support keymaps and other
>> nice stuff in the future.
>
> Note at_keyboard is for PC/AT keyboards. =A0But what you said applies to
> usb_keyboard too.
>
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


