Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ihq0M-0005ia-2K
	for mharc-grub-devel@gnu.org; Tue, 16 Oct 2007 13:14:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ihq0J-0005gN-LD
	for grub-devel@gnu.org; Tue, 16 Oct 2007 13:14:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ihq0H-0005dL-6W
	for grub-devel@gnu.org; Tue, 16 Oct 2007 13:14:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ihq0H-0005dI-1N
	for grub-devel@gnu.org; Tue, 16 Oct 2007 13:14:49 -0400
Received: from nz-out-0506.google.com ([64.233.162.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1Ihq0G-0003hQ-PS
	for grub-devel@gnu.org; Tue, 16 Oct 2007 13:14:48 -0400
Received: by nz-out-0506.google.com with SMTP id f1so1249112nzc
	for <grub-devel@gnu.org>; Tue, 16 Oct 2007 10:14:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=8YU4b1OtjnPGsdT8R+trkSAsiPD23xk00/ixPuOCiDU=;
	b=dtQGWr+f4sN2uaqkBhzREzcbKrU4EG9m3prdgcsD2L3WprcZp74UrVuiIamRUlrCHUmMjwU/WEuBdyVp/z1nkih1JjRtYFu4F6mrxSEQdya1brqC0zWjUddzpNLKQyB/NRq8WsuJMZuzX6jpLFNfJA2miQ6YlBpA1bjq66nPTT0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=JIA6kCXSTwS3uJsDRUrjTjFmzab4NF4gOBJpSVFIjJpuLAtYma+OveHkrWjPMrw9WocJK9GF00Zs57j9zxH/H1/TUE0U26teGsCGtOuwhNXYGWYh5wlwjN3P5WvRomBQRX+QKISkusGsv9iUJ4TajgiONpHPb/hzeHw6dwdjN3M=
Received: by 10.115.93.16 with SMTP id v16mr8668693wal.1192554884345;
	Tue, 16 Oct 2007 10:14:44 -0700 (PDT)
Received: by 10.114.26.2 with HTTP; Tue, 16 Oct 2007 10:14:44 -0700 (PDT)
Message-ID: <8a2a06bb0710161014l24c26a44of894c2a04977e23f@mail.gmail.com>
Date: Tue, 16 Oct 2007 18:14:44 +0100
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071014120055.GB16638@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20071012161955.GA26491@thorin>
	<20071012220337.GB21996@coresystems.de>
	<20071014120055.GB16638@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ELF program header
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
X-List-Received-Date: Tue, 16 Oct 2007 17:14:51 -0000

Hell[o]

> [...]

I test this patch on Pegasos 1 and Pegasos 2 and in both cases grub
image hangs on OF prompt when I tired to boot it :( Reverting it makes
grub bootable again.

-- 
--- Marcin 'Morgoth' Kurek ---


