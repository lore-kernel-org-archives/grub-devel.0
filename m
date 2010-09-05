Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OsGv9-0003Ny-Ck
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2010 11:14:15 -0400
Received: from [140.186.70.92] (port=49712 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OsGv5-0003Le-5W
	for grub-devel@gnu.org; Sun, 05 Sep 2010 11:14:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OsGv4-0002fc-7i
	for grub-devel@gnu.org; Sun, 05 Sep 2010 11:14:11 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:57054)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OsGv4-0002fR-5X
	for grub-devel@gnu.org; Sun, 05 Sep 2010 11:14:10 -0400
Received: by qwf7 with SMTP id 7so4324198qwf.0
	for <grub-devel@gnu.org>; Sun, 05 Sep 2010 08:14:09 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.52.26 with SMTP id f26mr2050219qcg.244.1283699649015; Sun,
	05 Sep 2010 08:14:09 -0700 (PDT)
Received: by 10.229.95.145 with HTTP; Sun, 5 Sep 2010 08:14:08 -0700 (PDT)
X-Originating-IP: [93.203.52.188]
In-Reply-To: <95379881410026@192.168.2.69>
References: <20100831105840.GW21862@riva.ucam.org>
	<95379881410026@192.168.2.69>
Date: Sun, 5 Sep 2010 17:14:08 +0200
Message-ID: <AANLkTin=7vtLJYpD8-SgCdZU29QV1hzfND0CV5ZU2T3g@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Detect other software using embedding area
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 05 Sep 2010 15:14:12 -0000

On Tue, Aug 31, 2010 at 2:54 PM, Thomas Schmitt <scdbackup@gmx.net> wrote:
> Maybe one should use external boot media of
> which GRUB can claim complete ownership.
> I.e. an USB stick or a CD which hosts GRUB and
> a custom configuration.
> This way, GRUB would have no shares in the
> embattled area at all.

This way, GRUB would be unusable on rack-mounted
servers in data centers. You can't add a USB stick or CD
there, if all you have is remote serial console access...

-cpghost.

-- 
Cordula's Web. http://www.cordula.ws/

