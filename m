Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HwvJL-0004mK-L7
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2007 03:24:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HwvJJ-0004li-Oe
	for grub-devel@gnu.org; Sat, 09 Jun 2007 03:24:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HwvJI-0004jw-2y
	for grub-devel@gnu.org; Sat, 09 Jun 2007 03:24:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HwvJH-0004jt-V5
	for grub-devel@gnu.org; Sat, 09 Jun 2007 03:24:32 -0400
Received: from ug-out-1314.google.com ([66.249.92.175])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HwvJH-0007XQ-Kt
	for grub-devel@gnu.org; Sat, 09 Jun 2007 03:24:31 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1234415ugf
	for <grub-devel@gnu.org>; Sat, 09 Jun 2007 00:24:30 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ppHQILfRI9lg7xMnB7XowpfsgBBGtl1QhFlO8Iz/UEKvnJJNBi5SE5CAtQd68vsUG2sFlN4T9K8v6oDbi74+CMgRlj980rlXvPYdZtsxSR63D5adh514gjYovlnyG1KsFo+vi2bZT4IzxxDrIm2OHSoengyC7HvfTfW3Oi05KFE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=OC3z8M/EGHLxXqHeDuSY1q9TwsFKd8lQ7iwMH+fuT48h4Whzol6nb4+CNRrNEXtPnLG8pZTVUnlb73fDyadI8JauAz0JVjZ4GFEz/JDkH5saJ/as4FM+bf+xYrF+6nzy4ZB40IYxdes6Wpn+z9xroIwibObCkPcwqkis5hIP2rY=
Received: by 10.78.160.2 with SMTP id i2mr1514379hue.1181373870558;
	Sat, 09 Jun 2007 00:24:30 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sat, 9 Jun 2007 00:24:30 -0700 (PDT)
Message-ID: <8c0c43de0706090024pa8e9429m6db1a01b371d5660@mail.gmail.com>
Date: Sat, 9 Jun 2007 03:24:30 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0706090001p58ec6fb4nf5d6ed14da6dd4a1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070608040212.GA2257@ws3.vdp.com>
	<20070609053747.GA9868@ws3.vdp.com>
	<8c0c43de0706090001p58ec6fb4nf5d6ed14da6dd4a1@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Variable assignment not working as expected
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
X-List-Received-Date: Sat, 09 Jun 2007 07:24:34 -0000

> I'm willing to implement this feature... Where do you, devs, think
> this would be better suited? In the set command, or in the
> grub_env_set function?

Hmm, after some further thought, I think it would make more sense to
put it in grub_env_set function because that allows the feature to be
use throughout the grub2 source code... It could be useful in some
places...

-- 
Alex Roman <alex.roman@gmail.com>


