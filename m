Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aXvDY-00068h-CK
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2016 13:28:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33304)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1aXvDV-00067J-Gc
	for grub-devel@gnu.org; Mon, 22 Feb 2016 13:28:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1aXvDS-0002xo-BG
	for grub-devel@gnu.org; Mon, 22 Feb 2016 13:28:17 -0500
Received: from mail-oi0-x236.google.com ([2607:f8b0:4003:c06::236]:35167)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1aXvDS-0002xf-6c
	for grub-devel@gnu.org; Mon, 22 Feb 2016 13:28:14 -0500
Received: by mail-oi0-x236.google.com with SMTP id x21so61093182oix.2
	for <grub-devel@gnu.org>; Mon, 22 Feb 2016 10:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type:content-transfer-encoding;
	bh=9oQmnugqZpRH7Wb6u++Np1+cvXbFKEkGHtHVVkbGnpI=;
	b=CMbAqdZlLxNsNZDsIc/bfMmsxHsTbKSzOZW2wRbp+XoK+9TBI6PVn7KnQ/eZ5CHXGI
	j7mB8uG6SUliShgrHk4UDxdJdCM5bB0Usp6HWDMXxSfuSqWIFkk1EZdSkcsUHJZvFJRz
	lxVPVa0cVXXqNuBsxthz0gXs9g2r3EQ04G53OOL+As4GH91Yl+CWVctBzymts13wtGU8
	1w4yksl8OaJSfNRn6MA335SBQzqW13ltVYseuC/e0LRn9Cdr4qeISsgqWi9jAF58Gasg
	U5CX+T18LNFV+OquFxgw+1zxe9MFAwC/61Su4SyjNT6Du7o+N4i0MZs8XDuOc3SUAybI
	QlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type
	:content-transfer-encoding;
	bh=9oQmnugqZpRH7Wb6u++Np1+cvXbFKEkGHtHVVkbGnpI=;
	b=QCZznKvn6agFdwxcBJROmtXPPBw1kzU1cGuM0HxC6HrWyVSYAriuBnhHhLwHja/a7n
	qZI6iF2L9pgz2zcMxRIzEQLzEcIDhZOSva8tCfa7EbPZItGTopUXyrcgaeDfx//d7Qc5
	c66umim6mIsPkpvX85z3t7fz/mfdYfeEHPqdRqqlbjRWqNbI7mJ6tQFmqDj1W2c0+QZh
	uGoM+b4hpRNHqyUWb+cGjuF4HAYimF5QXtmkakC1HNHs6S5J/mdYUOEp0Whkwvm3llmy
	/gUmdWUP1I40s3QF3jGRRnbQ+DiNDJw3IbFrUEjlWZiBRWIVw8ijYB7cF/2XD2BDMjPK
	hKFA==
X-Gm-Message-State: AG10YOSBEeitJJ2MAvmIuYMscm+vNRzAdk70id/51BReHqXhUVIZ3AQLrwyrsWvfS4O4lw==
X-Received: by 10.202.239.7 with SMTP id n7mr23129078oih.15.1456165693496;
	Mon, 22 Feb 2016 10:28:13 -0800 (PST)
Received: from [192.168.0.76] (cpe-70-123-244-133.satx.res.rr.com.
	[70.123.244.133]) by smtp.gmail.com with ESMTPSA id
	wt9sm17643711obb.18.2016.02.22.10.28.12 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 22 Feb 2016 10:28:12 -0800 (PST)
Subject: Re: Fwd: RE: GRUB release schedule?
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <94D0CD8314A33A4D9D801C0FE68B40295BEE7B3B@G9W0745.americas.hpqcorp.net>
	<CAEaD8JPeB2-pcPKtM=ovdXc45mNNNkVx-eJqZ8LLVeDJctNzqg@mail.gmail.com>
	<CAEaD8JMQC6H+qJCWPpe9WcO8ec4NvMpUOqbJ8GXE+EeTaKAciw@mail.gmail.com>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Message-ID: <56CB533C.6040607@gmail.com>
Date: Mon, 22 Feb 2016 12:28:12 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:42.0) Gecko/20100101
	Firefox/42.0 SeaMonkey/2.39
MIME-Version: 1.0
In-Reply-To: <CAEaD8JMQC6H+qJCWPpe9WcO8ec4NvMpUOqbJ8GXE+EeTaKAciw@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::236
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
X-List-Received-Date: Mon, 22 Feb 2016 18:28:18 -0000

Any progress on this?


Vladimir 'phcoder' Serbinenko wrote:
> ---------- Message transféré ----------
> De : "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
> Date : 4 janv. 2016 10:40 PM
> Objet : RE: GRUB release schedule?
> À : "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
> Cc :
>
> I'm currently running tests in order to make next beta. I see quite some
> failures and try to sort them out


