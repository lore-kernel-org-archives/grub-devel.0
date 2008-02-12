Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOtCL-0008BM-TC
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2008 06:21:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOtCJ-00089M-Du
	for grub-devel@gnu.org; Tue, 12 Feb 2008 06:21:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOtCE-00082S-4f
	for grub-devel@gnu.org; Tue, 12 Feb 2008 06:21:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOtCD-00082D-VJ
	for grub-devel@gnu.org; Tue, 12 Feb 2008 06:21:06 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JOtCD-0000rB-Lp
	for grub-devel@gnu.org; Tue, 12 Feb 2008 06:21:05 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JOtCA-0002R1-O8
	for grub-devel@gnu.org; Tue, 12 Feb 2008 12:21:05 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JOtAE-0004xw-PQ
	for grub-devel@gnu.org; Tue, 12 Feb 2008 12:19:02 +0100
Date: Tue, 12 Feb 2008 12:19:02 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080212111902.GC18073@thorin>
References: <ca0f59980802091041g7971cffeq74083b91bb229c5e@mail.gmail.com>
	<fol7j5$481$1@ger.gmane.org>
	<ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<fonfl2$kj5$1@ger.gmane.org>
	<ca0f59980802101428j33f31b63t3ec0f1d2575c78fb@mail.gmail.com>
	<fopl01$k6u$1@ger.gmane.org>
	<ca0f59980802110628n5813d59bq7bc204c42ca6166e@mail.gmail.com>
	<ca0f59980802111245u20674c61h9435e19d3053c49a@mail.gmail.com>
	<ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>
	<1202766709.5108.7.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1202766709.5108.7.camel@k9.localnet>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Tue, 12 Feb 2008 11:21:11 -0000

On Mon, Feb 11, 2008 at 01:51:49PM -0800, walt wrote:
> 
> Any BSD kernel I try to load, including /boot/loader, gives me a 'free 
> magic broken' error.  Same with 'multiboot netbsd'.

Sounds like an error I've seen before.  What is the exact error you see,
and when?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


