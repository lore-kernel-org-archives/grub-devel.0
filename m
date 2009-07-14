Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQmKa-0002AT-Nl
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 14:02:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQmKX-000272-T8
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:02:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQmKT-00020M-Cq
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:02:17 -0400
Received: from [199.232.76.173] (port=43195 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQmKS-0001zy-As
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:02:12 -0400
Received: from aybabtu.com ([69.60.117.155]:60845)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MQmKR-0003ru-M6
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:02:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MQlFO-0000bH-W1
	for grub-devel@gnu.org; Tue, 14 Jul 2009 18:52:55 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MQmKO-0002mF-Hn
	for grub-devel@gnu.org; Tue, 14 Jul 2009 20:02:08 +0200
Date: Tue, 14 Jul 2009 20:02:08 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090714180208.GE10523@thorin>
References: <ca0f59980907120644j615c71c4h5bbdedc9d377a83c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980907120644j615c71c4h5bbdedc9d377a83c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Support graphics output protocol in EFI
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
X-List-Received-Date: Tue, 14 Jul 2009 18:02:18 -0000

On Sun, Jul 12, 2009 at 09:44:34PM +0800, Bean wrote:
> Hi,
> 
> MacBooks 5.x supports the new graphics output protocol in UEFI, while
> the older UGA draw protocol doesn't work anymore. This patch add
> support for graphics output protocol so that linux loader can get
> video information correctly.

Hi,

Please could you get Vladimir to check this patch?  He's working (or had plans
for) splitting arch-specific parts of the EFI video support so we can e.g.
use gfxterm on EFI or port the generic Linux loader to EFI.

(He's just back from vacation, but I suppose he'll read this mail soonish
now :-))

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


