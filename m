Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNbvS-0003gO-WB
	for mharc-grub-devel@gnu.org; Tue, 17 Feb 2015 01:46:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52724)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YNbvQ-0003fh-MX
	for grub-devel@gnu.org; Tue, 17 Feb 2015 01:46:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YNbvP-0003XS-Rx
	for grub-devel@gnu.org; Tue, 17 Feb 2015 01:46:28 -0500
Received: from mail-qc0-x229.google.com ([2607:f8b0:400d:c01::229]:49223)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YNbvP-0003XK-Nd
	for grub-devel@gnu.org; Tue, 17 Feb 2015 01:46:27 -0500
Received: by mail-qc0-f169.google.com with SMTP id m20so27304192qcx.0
	for <grub-devel@gnu.org>; Mon, 16 Feb 2015 22:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=DMk4YmBv16llh1TtEgG9ycO8lJy9ZVALFRnQrefUTGs=;
	b=NNhXoi0ssN2tccUPxRmmW10xIfD3ng7nbBeejZLECFyIN8BVJmWGRSFE2vRaimP7ma
	C0ADO5VZSEHQjIWLwz5dsoVXwMqnAnsCOn1TlNqBIrXWrBgKLoa3DkSWtDvCdH/KJouX
	XjNw4ItR7pB9X4cxoZTYj1+AqjuYaP0kCaJM7qCw0LDlHoE5gxQbjduw7KFehfCQ2cPb
	iIoyku1FS77dKi+0uvfWkddBciMIDQuMDCo5FQBnfGAuzzDYhwoF82wj3HB1N6otFmIJ
	wbiGVPAcd6CwSly8MnvckmljqJw1ogh0WLy7pvOpzGDgygJRPZ03EzTwJ1e2i3FG2hx1
	5ccA==
MIME-Version: 1.0
X-Received: by 10.140.234.136 with SMTP id f130mr87812qhc.49.1424155586928;
	Mon, 16 Feb 2015 22:46:26 -0800 (PST)
Received: by 10.140.142.207 with HTTP; Mon, 16 Feb 2015 22:46:26 -0800 (PST)
In-Reply-To: <CAECFOThbwH4W2jx+RJ6KNt7ZBStKYD3WZ9+-5SqPLyw4iFibRQ@mail.gmail.com>
References: <CAECFOThbwH4W2jx+RJ6KNt7ZBStKYD3WZ9+-5SqPLyw4iFibRQ@mail.gmail.com>
Date: Tue, 17 Feb 2015 09:46:26 +0300
Message-ID: <CAA91j0UH74DtpCzaK5ruKHo9knKM_8Dr7ZEavYC5mhNH8kCfhw@mail.gmail.com>
Subject: Re: How to hook bios function?!
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::229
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
X-List-Received-Date: Tue, 17 Feb 2015 06:46:29 -0000

On Tue, Feb 17, 2015 at 9:12 AM, Navid Movahedi <n.movahedi67@gmail.com> wrote:
> Hi
> Does grub2 have a mechanism to hook bios disk read function (int 0x13) and
> replace it with a new function? if it is possible how can i do that and
> which part of code is responsible for it?

I'm not aware of any generic code to install resident handler. Special
case is drivemap command which does exactly that. What exactly are you
trying to do?

