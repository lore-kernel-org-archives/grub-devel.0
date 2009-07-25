Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUk5M-0000yI-6g
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:27:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUk5K-0000vv-Mk
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:26:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUk5G-0000nW-5U
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:26:58 -0400
Received: from [199.232.76.173] (port=47873 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUk5F-0000nS-VL
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:26:53 -0400
Received: from aybabtu.com ([69.60.117.155]:58304)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MUk5F-0004IP-Iz
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:26:53 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUizC-00029I-3V
	for grub-devel@gnu.org; Sat, 25 Jul 2009 17:16:34 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUk5C-0003Hm-Pn
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:26:50 +0200
Date: Sat, 25 Jul 2009 18:26:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090725162650.GJ12326@thorin>
References: <d7ead6de0907230249g1662f38dv9d2e9cfd16016b88@mail.gmail.com>
	<1248381129.2661.79.camel@mj>
	<d7ead6de0907231344j79b7a085o5683c05c142537b8@mail.gmail.com>
	<1248394764.2661.248.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1248394764.2661.248.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH 2/2] SDL support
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
X-List-Received-Date: Sat, 25 Jul 2009 16:26:58 -0000

On Thu, Jul 23, 2009 at 08:19:24PM -0400, Pavel Roskin wrote:
> 
> Also, when compiling on PowerPC, configure reports that SDL is enabled,
> but it is not.  The same applies to USB support.

Shouldn't it be enabled in all architectures?  Unfortunately, the grub-emu
definition is arch-specific, but other than this the rest is portable.

This would be the first time gfxterm works on powerpc.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


