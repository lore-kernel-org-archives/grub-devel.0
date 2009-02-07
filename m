Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVuKg-00077z-Lq
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 16:03:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVuKf-00076e-Bs
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:03:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVuKd-00074Y-9O
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:03:20 -0500
Received: from [199.232.76.173] (port=42604 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVuKd-00074R-5b
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:03:19 -0500
Received: from aybabtu.com ([69.60.117.155]:51390)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1LVuKZ-0007ft-Qz; Sat, 07 Feb 2009 16:03:16 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1LVuFN-00061w-5K; Sat, 07 Feb 2009 21:57:53 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1LVuK4-0001Wk-6P; Sat, 07 Feb 2009 22:02:44 +0100
Date: Sat, 7 Feb 2009 22:02:44 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090207210244.GL988@thorin>
References: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Michael Scherer <misc@mandriva.org>, assign@gnu.org
Subject: Re: [PATCH] support of hfsx ( case comparaison )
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
X-List-Received-Date: Sat, 07 Feb 2009 21:03:21 -0000

On Mon, Jan 12, 2009 at 10:52:48PM +0100, Michael Scherer wrote:
> Hi,
> 
> Here is the second patch, for hfsx support. This patch replace the  
> precedent.
> 
> It is slightly more complex, and I didn't tested it on hfsx as I do  
> not have a proper partition.
> But so far, it detect correctly config file on hfsplus.

Hi,

Thanks for your contribution.  Would you be willing to assign copyright to
the FSF for this?  If you're fine with it, please let the FSF copyright
clerk (CCed) know so he can send you the form.

Thanks!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


