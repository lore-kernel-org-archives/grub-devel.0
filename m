Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PUMwt-0001La-Oy
	for mharc-grub-devel@gnu.org; Sun, 19 Dec 2010 12:21:31 -0500
Received: from [140.186.70.92] (port=48574 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PUMwk-0001Hq-MA
	for grub-devel@gnu.org; Sun, 19 Dec 2010 12:21:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PUMwZ-0007Ni-Mo
	for grub-devel@gnu.org; Sun, 19 Dec 2010 12:21:12 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.121]:63955)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PUMwZ-0007NI-JC
	for grub-devel@gnu.org; Sun, 19 Dec 2010 12:21:11 -0500
X-Authority-Analysis: v=1.1 cv=uESSSoDEku2quKX/oFXS2Smn5+55LTFcWFr5T5T8nFs=
	c=1 sm=0 a=IkcTkHD0fZMA:10 a=JmtI77n5PKyEllQSDapvNg==:17
	a=AbFxCVV8MfrvvLSGIugA:9 a=ix8QXk_tC9JfiTQH43pAFaHQF0IA:4
	a=QEXdDO2ut3YA:10 a=JmtI77n5PKyEllQSDapvNg==:117
X-Cloudmark-Score: 0
X-Originating-IP: 184.91.189.177
Received: from [184.91.189.177] ([184.91.189.177:46067] helo=[192.168.1.2])
	by cdptpa-oedge01.mail.rr.com (envelope-from <psusi@cfl.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id 57/47-07087-40F3E0D4; Sun, 19 Dec 2010 17:21:09 +0000
Message-ID: <4D0E3F04.6040203@cfl.rr.com>
Date: Sun, 19 Dec 2010 12:21:08 -0500
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.13) Gecko/20101208 Thunderbird/3.1.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4D0D2604.5060607@cfl.rr.com> <4D0D2D33.1050903@gmail.com>
In-Reply-To: <4D0D2D33.1050903@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Cc: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: Altering the font size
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
X-List-Received-Date: Sun, 19 Dec 2010 17:21:30 -0000

On 12/18/2010 04:52 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> The only problem on GRUB side was ignoring errors from
> FT_Set_Pixel_Sizes. The underlying problem is that freetype is unable to
> scale bitmap fonts like unifont. You can either take the issue to
> freetype devs or use TTF fonts (TTF font of unifont is available)

That makes sense.  I tried using a ttf: 
/usr/share/fonts/truetype/ubuntu-font-family/Ubuntu-R.tff and get a 
bunch of unknown gsub feature errors for sups, tnum, ss01, sinf, salt, 
pnum, ordn, numr, frac, locl, dnom, case, and calt fetures.

