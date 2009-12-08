Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHpnG-0005lY-1g
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 21:27:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHpnF-0005lT-2d
	for grub-devel@gnu.org; Mon, 07 Dec 2009 21:27:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHpnA-0005gk-Fx
	for grub-devel@gnu.org; Mon, 07 Dec 2009 21:27:12 -0500
Received: from [199.232.76.173] (port=45554 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHpnA-0005gh-AI
	for grub-devel@gnu.org; Mon, 07 Dec 2009 21:27:08 -0500
Received: from mail-ew0-f215.google.com ([209.85.219.215]:48591)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richih.mailinglist@gmail.com>) id 1NHpnA-00035C-0k
	for grub-devel@gnu.org; Mon, 07 Dec 2009 21:27:08 -0500
Received: by ewy7 with SMTP id 7so6625572ewy.32
	for <grub-devel@gnu.org>; Mon, 07 Dec 2009 18:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=CvhCVA6/CMirDqJuFDOR7wyrHdrRGSxd0f1WjMrNaOU=;
	b=g6Iki/4bhMkSSajgXS9nIS/+59PT+u3GAwfzIdE4lmffEl5pd6Be2D446VObAwLsO4
	w0r5a17h0Z/jQj0iw9NB3BTc3hRS5mPaxUj4ljT67RbV3Xjn4tmk7Y6MoU+M61W/U+gt
	BLSheaeVKiBK1D96gJ8lgOLqReo632TBpStt4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=NSBuNbx+iOY5/ujOKBszDg1+Qk01JMCgqF8WpAGaEmqRL6jRTAcxAnu2Us5DRADnIK
	LfO24hwyRG1rmWY9ztKV2HqVZ5pYLSAnvvcqF4PDZM7fUKTQP6nrphz2kH9ZrMllqffi
	PYuF8wqgth9wwSLn7SbcrbtLQg5fiKzNxLJ3I=
MIME-Version: 1.0
Received: by 10.213.47.9 with SMTP id l9mr4380210ebf.93.1260239225960; Mon, 07 
	Dec 2009 18:27:05 -0800 (PST)
In-Reply-To: <20091207124824.GA22549@riva.ucam.org>
References: <2d460de70912011836maee8ab8m58b4c626e6240eb5@mail.gmail.com>
	<20091202084721.GJ6439@riva.ucam.org>
	<2d460de70912020101l26498693k2e7b8a8e94821cd1@mail.gmail.com>
	<20091202101429.GL6439@riva.ucam.org> <20091204213154.GO1528@thorin>
	<20091207124824.GA22549@riva.ucam.org>
Date: Tue, 8 Dec 2009 03:27:05 +0100
Message-ID: <2d460de70912071827w432a179m7faf0fcb9ac664c6@mail.gmail.com>
From: Richard Hartmann <richih.mailinglist@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fixed some typos
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Dec 2009 02:27:13 -0000

On Mon, Dec 7, 2009 at 13:48, Colin Watson <cjwatson@ubuntu.com> wrote:

> OK. I've committed the patch at the head of this thread, then. Thanks,
> Richard.

Thanks for commiting to legacy :)


Richard


