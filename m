Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md2Y4-0008Se-G0
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 09:46:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md2Xz-0008Qc-MN
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:46:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md2Xt-0008Mz-Pa
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:46:50 -0400
Received: from [199.232.76.173] (port=57510 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md2Xs-0008M8-0Q
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:46:44 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45243 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Md2Xq-0002cf-SN
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:46:43 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Md2Xo-0005d5-NZ
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:46:40 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Md2Xo-0000LK-0W
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:46:40 +0200
Date: Mon, 17 Aug 2009 15:46:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090817134639.GJ32551@thorin>
References: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [GITGRUB] FB driver for EFI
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
X-List-Received-Date: Mon, 17 Aug 2009 13:46:53 -0000

On Sun, Aug 16, 2009 at 03:20:19PM +0800, Bean wrote:
> Hi,
> 
> This patch adds efi fb driver, with it, you can use graphic mode in EFI.
> 
> Add the following modules in grub.efi:
> 
> video efi_fb gfxterm font png jpeg
> 
> And use this in grub.cfg to enable graphics mode: (0x0 means use the
> current screen size, you can also specific size like 1280x800)
> 
> loadfont /unifont.pf2
> set gfxmode="0x0"
> terminal_output.gfxterm
> background_image /splash.png
> 
> The patch can be downloaded at:
> 
> http://github.com/bean123/grub/tree/master

Hi Bean,

This is very nice (as well as the OLPC one), but could you please send
patches as attachments?  Referring to an URL doesn't make it easy for
review/discussion.

Thanks!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


