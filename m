Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfZ0H-0008Jq-IA
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 08:50:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfZ0F-0008Gq-K2
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:50:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfZ0E-0008Fu-HY
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:50:27 -0400
Received: from [199.232.76.173] (port=40906 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfZ0E-0008Fi-CW
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:50:26 -0400
Received: from ey-out-1920.google.com ([74.125.78.148]:38525)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfZ0D-0008OM-My
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:50:26 -0400
Received: by ey-out-1920.google.com with SMTP id 5so698604eyb.24
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 05:50:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=3cMAuk1K57XqfcN0JVRGUUGVaDa8dAuFSznPYluNUy4=;
	b=TqRuQxJz7imSLSNU7yW5t/iYT1cVt2tYCVisuLpJSmOS7u0iy4ZmYuuEMKQWimjMIc
	ZC9bwumPtspeAtitVHXDln8A12SELAm74xK8FqhwLsVV6r+l/qtRxwmn8/0giiipttyc
	gp7ds5SYrVLb54HQAJF2zU481oM3fBIqEgNvI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZQle+DEnwsJlb/u5mskdTfqHDji/UZkyI6vw0FZ27OiaN7ISrREAkBw958sDOUFNnT
	SKt8TvL70yCRZSl/4REms7FN0oFTBKDwb4GfWIaibgapQP5Tcjz/idKgdB+2wu5aBssv
	V5DQk+u/KP9tI4L9bBcAnjtRDaJij4d+7JG3U=
MIME-Version: 1.0
Received: by 10.210.135.10 with SMTP id i10mr2798896ebd.91.1251118222267; Mon, 
	24 Aug 2009 05:50:22 -0700 (PDT)
In-Reply-To: <20090824115726.GA18956@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<20090823222745.GA25665@thorin> <20090824091109.GC11691@riva.ucam.org>
	<20090824115726.GA18956@thorin>
Date: Mon, 24 Aug 2009 14:50:22 +0200
Message-ID: <d7ead6de0908240550t61168403p26e6ee2dabc4914b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Mon, 24 Aug 2009 12:50:27 -0000

On Mon, Aug 24, 2009 at 1:57 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Aug 24, 2009 at 10:11:10AM +0100, Colin Watson wrote:
>> > But in at_keyboard it's definitely possible (check how we handle e.g. =
CTRL
>> > or SHIFT keys).
>>
>> No, that code only spots make scan codes arriving after GRUB's terminal
>> starts up. AFAICS it has no way to tell whether e.g. Shift was held down
>> already when GRUB started
>
> Ah, you're right on this..
>
In this particular case yes. But I can imagine other cases when it
doesn't matter. E.g. if a distro wants to show a notice before booting
single user entry and user wants to press shift to bypass this notice.
>> (except through the vagaries of key repeat),
>
> ..but on this too. =A0Why not check for key repeat? =A0The controller gen=
erates
> them for all keys AFAIK.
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



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


