Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUEsA-0004LX-Mi
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2016 09:39:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36029)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aUEs8-0004Hb-Q4
	for grub-devel@gnu.org; Fri, 12 Feb 2016 09:39:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aUEs7-00031P-Sd
	for grub-devel@gnu.org; Fri, 12 Feb 2016 09:39:00 -0500
Received: from mail-ig0-x236.google.com ([2607:f8b0:4001:c05::236]:38600)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aUEs7-00031L-OI
	for grub-devel@gnu.org; Fri, 12 Feb 2016 09:38:59 -0500
Received: by mail-ig0-x236.google.com with SMTP id y8so11426474igp.1
	for <grub-devel@gnu.org>; Fri, 12 Feb 2016 06:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=A2RJT9ri2ZX1OdsbK8nntkqd3ua7yV/J91cC+RGAx+U=;
	b=Ob0/dRNN54eBCW7HJf3JsMK3q0ccCWc1JutjueIcupdDtiCeBgzEOqY6p9AWKM0gBk
	xkj6PVYFmXBnn9QCSRiDB+H26hCzpJ+x13wDBYfBJehlnVQVNppjn6b2JtsxR2s5IY9X
	FTKiaDQfvm13M6A5Ogw7evSOyskYtWcOql8lnO1XgDtpdz/CNb2wJqoA0fJeaVJjf7UZ
	/nNiH4UkVvYde6/O0DTcsJLT8WGbVonYa1wirWROJktSrZcaMyzqEraEwFe4VuGuA0TP
	wEgUWIcFmdibWZ5abr7crDdd8Lulq8XoOtLU8yGiNZDpgspy6uxGk5Ti8+x6jeM1/AqM
	SS6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=A2RJT9ri2ZX1OdsbK8nntkqd3ua7yV/J91cC+RGAx+U=;
	b=c2uuIrlWpp2uhpevNLC6ED4XOqfTT9dJAXPhFwvtaLLDzMPtP1ATWKnCWwOe0Yx04b
	aKROfbwsRKne+7oM0HjF2VUREcx5qKaZUhNrX7jVmRqeaskmJUnibYPsYCDJ4MrNa2cC
	/PvvJHmylm+tePOTcZTkux0gK6KabuHvLIVPntg9lKdDcPY0s+IIE+ctppJYAMr/bOBK
	HAQS04CsCQ14kDXCetAXJcewhdWf0Ix3tO2VRb7mnUsb943YsXtpSw5J80Ole372zQAA
	0iO6611SAo3Xbou5tK9j9CASFjVJV+ttXYo8MXcy+YF72uiQd3beSF4461cbTav9HaEz
	OHKA==
X-Gm-Message-State: AG10YOQSsLhhRBnH+Ltu+wUx7xZJ0KHWYpWP8VKIDur8Bc9QXVUGSZWR6mClI1JvQEPyCkQm/PiYXDBzeauVeg==
MIME-Version: 1.0
X-Received: by 10.50.61.132 with SMTP id p4mr3375317igr.55.1455287938554; Fri,
	12 Feb 2016 06:38:58 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Fri, 12 Feb 2016 06:38:58 -0800 (PST)
In-Reply-To: <56BDEC31.30409@gmail.com>
References: <1454691380-8296-1-git-send-email-arvidjaar@gmail.com>
	<56BDEC31.30409@gmail.com>
Date: Fri, 12 Feb 2016 17:38:58 +0300
Message-ID: <CAA91j0W7ADgXRpc=1FC-ibR3a6uGfLCSnjWMJNA-Z4sF9aVOoQ@mail.gmail.com>
Subject: Re: [PATCH] efidisk: prevent errors from diskfilter scan of removable
	drives
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::236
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
X-List-Received-Date: Fri, 12 Feb 2016 14:39:01 -0000

On Fri, Feb 12, 2016 at 5:29 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 05.02.2016 17:56, Andrei Borzenkov wrote:
>> Map EFI_NO_MEDIA to GRUB_ERR_OUT_OF_RANGE that is ignored by diskfilter.=
 This
>> actually matches pretty close (we obviously attempt to read outside of m=
edia)
>> and avoids adding more error codes.
>>
>> This affects only internally initiated scans. If read/write from removab=
le is
>> explicitly requested, we still return an error and text explanation is m=
ore
>> clear for user than generic error.
>>
>> Reported and tested by Andreas Loew <Andreas.Loew@gmx.net>
>>
> I feel like we should be fixing diskfilter. Consider another case: dead
> disk dangling on cable and returning mostly I/O errors

Could you explain what do you mean? Removable media detection remains
valid case and cannot be solved without low level driver cooperation
anyway. If you mean some ratelimiting, this probably has to go into
core, not in diskfilter, but it looks orthogonal to this patch.

