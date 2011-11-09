Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RODOL-00048Q-2r
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2011 14:00:57 -0500
Received: from eggs.gnu.org ([140.186.70.92]:50194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1RODOI-00046r-Cw
	for grub-devel@gnu.org; Wed, 09 Nov 2011 14:00:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1RODOH-0000Lm-ED
	for grub-devel@gnu.org; Wed, 09 Nov 2011 14:00:54 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.123]:43671)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1RODOH-0000Lf-7K
	for grub-devel@gnu.org; Wed, 09 Nov 2011 14:00:53 -0500
X-Authority-Analysis: v=2.0 cv=a5qyBDuF c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=69kAZAqfIPEA:10 a=IkcTkHD0fZMA:10 a=iqbd_gfJb-sn_bIJ6mcA:9
	a=QEXdDO2ut3YA:10 a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:50466] helo=[10.1.1.230])
	by cdptpa-oedge04.mail.rr.com (envelope-from <psusi@cfl.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id DA/82-15611-4EDCABE4; Wed, 09 Nov 2011 19:00:52 +0000
Message-ID: <4EBACDE3.6070803@cfl.rr.com>
Date: Wed, 09 Nov 2011 14:00:51 -0500
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:7.0.1) Gecko/20110929 Thunderbird/7.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: EFI Graphics
References: <4EB9E16A.8040705@cfl.rr.com> <4EBA3F49.2020508@gmail.com>
In-Reply-To: <4EBA3F49.2020508@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.123
Cc: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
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
X-List-Received-Date: Wed, 09 Nov 2011 19:00:55 -0000

On 11/9/2011 3:52 AM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> With GOP GRUB just uses whatever EFI gives it. How it is implemented
> inside EFI GRUB has no idea and no control over it. So you have to ask
> EFI developpers.

Yes, but is EFI capable of supplying grub with graphics support or is 
the GOP interface inherently text only?

