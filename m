Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZf5d-00034h-Fh
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2010 01:39:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZf5a-00033b-65
	for grub-devel@gnu.org; Tue, 26 Jan 2010 01:39:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZf5U-00033P-BP
	for grub-devel@gnu.org; Tue, 26 Jan 2010 01:39:48 -0500
Received: from [199.232.76.173] (port=36310 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZf5T-00033M-Vf
	for grub-devel@gnu.org; Tue, 26 Jan 2010 01:39:44 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:38833)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <evgenyz@gmail.com>) id 1NZf5T-0006Xj-Hn
	for grub-devel@gnu.org; Tue, 26 Jan 2010 01:39:43 -0500
Received: by bwz7 with SMTP id 7so1145835bwz.26
	for <grub-devel@gnu.org>; Mon, 25 Jan 2010 22:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer
	:content-transfer-encoding;
	bh=cU5iGeM3DgXmjTHQqc4EYQ5+9YmySOoz7L06soW4lQQ=;
	b=kSWNFN6PKI1kx2C1tVeMm0qCFmx1ddfgb+EYV6dAa1kbbv8Gf+QNo95v3edXKDJxMA
	iT42ZrSbWXG7UJCvcoGzXZZwrkZVui146QAlzf83czfrKXqSoMK+8ufUpCbkVAs07myr
	MQjX17EkVUj+v9LKytyeWLO8IB+wOOzy/gK4I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer:content-transfer-encoding;
	b=oMnirvJuiD5FF3jhIMHUH4qb9p8vukrdLHQzB/03/Jl7sw+qboXu6ZrTrR6MJZgG9L
	/rsotZ9j7EWnm7y5x05j6pvwkCFh527nyenZBnH4PeC+XEzwgWFV0DbE0e+Bwx6vBq8s
	IqTdSugbmVXF10TqoVFuwiCYJGahWjSRfq0Z8=
Received: by 10.204.138.143 with SMTP id a15mr248526bku.153.1264487982582;
	Mon, 25 Jan 2010 22:39:42 -0800 (PST)
Received: from ?78.140.16.69? ([78.140.16.69])
	by mx.google.com with ESMTPS id 16sm2496333bwz.11.2010.01.25.22.39.41
	(version=SSLv3 cipher=RC4-MD5); Mon, 25 Jan 2010 22:39:42 -0800 (PST)
From: Evgeny Kolesnikov <evgenyz@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100125230714.GA4817@pina.cat>
References: <20100125230714.GA4817@pina.cat>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 26 Jan 2010 12:39:40 +0600
Message-ID: <1264487980.2131.9.camel@EK>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: macrofy fontcontants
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
X-List-Received-Date: Tue, 26 Jan 2010 06:39:50 -0000

On Mon, 2010-01-25 at 23:07 +0000, Carles Pina i Estany wrote:

> Find attached a way to macrofy the constants from font files between
> util and grub kernel.
> 
> Comments, name changes, etc. are welcomed.

Can you please consider my patch for anti-aliased fonts
in your scheme. It's in the way to be added into trunk.

(http://lists.gnu.org/archive/html/grub-devel/2010-01/msg00301.html)



