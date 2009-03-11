Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhQ1P-0001PN-8S
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2009 11:07:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhQ1N-0001P9-Le
	for grub-devel@gnu.org; Wed, 11 Mar 2009 11:07:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhQ1M-0001Os-4j
	for grub-devel@gnu.org; Wed, 11 Mar 2009 11:07:01 -0400
Received: from [199.232.76.173] (port=46947 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhQ1M-0001Oo-29
	for grub-devel@gnu.org; Wed, 11 Mar 2009 11:07:00 -0400
Received: from main.gmane.org ([80.91.229.2]:39539 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1LhQ1L-0002Rd-9M
	for grub-devel@gnu.org; Wed, 11 Mar 2009 11:06:59 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1LhQ1I-0005B8-85
	for grub-devel@gnu.org; Wed, 11 Mar 2009 15:06:56 +0000
Received: from 65.111.170.175 ([65.111.170.175])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 11 Mar 2009 15:06:56 +0000
Received: from grante by 65.111.170.175 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 11 Mar 2009 15:06:56 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Grant Edwards <grante@visi.com>
Date: Wed, 11 Mar 2009 15:06:44 +0000 (UTC)
Message-ID: <gp8k24$d44$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp6u7p$sc8$1@ger.gmane.org>
	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 65.111.170.175
User-Agent: slrn/pre0.9.9-102 (Linux)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Wed, 11 Mar 2009 15:07:01 -0000

On 2009-03-11, Peter Cros <pxwpxw8@gmail.com> wrote:
> Hi,
>
>
> Try the other instructions for MacBook
>
>
> http://grub.enbug.org/TestingOnMacbook ( recentlu updated )
>
> including bless --folder --file --setBoot
>
> (not --mount)

When I do that, it still goes through 15 of the 2-second
time-wasting operations, then it boots directly into OS-X.
I was under the impression that the --folder version only
worked if grub was installed in the default HFS filesystem.

Changing back to the "--mount" version of the bless command
results in the same 30-second delay, but at least it loads
grub.efi.

-- 
Grant Edwards                   grante             Yow! LBJ, LBJ, how many
                                  at               JOKES did you tell today??!
                               visi.com            



