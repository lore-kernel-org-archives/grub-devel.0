Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ky7O7-0002Xj-Uq
	for mharc-grub-devel@gnu.org; Thu, 06 Nov 2008 11:07:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ky7O4-0002Vk-Sa
	for grub-devel@gnu.org; Thu, 06 Nov 2008 11:07:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ky7O3-0002UI-6t
	for grub-devel@gnu.org; Thu, 06 Nov 2008 11:07:12 -0500
Received: from [199.232.76.173] (port=47076 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ky7O3-0002Tz-0O
	for grub-devel@gnu.org; Thu, 06 Nov 2008 11:07:11 -0500
Received: from aybabtu.com ([69.60.117.155]:41866)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ky7O3-0003Ia-17
	for grub-devel@gnu.org; Thu, 06 Nov 2008 11:07:11 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1Ky7NH-0006sb-3V
	for grub-devel@gnu.org; Thu, 06 Nov 2008 17:06:23 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Ky7Na-00070p-02
	for grub-devel@gnu.org; Thu, 06 Nov 2008 17:06:42 +0100
Date: Thu, 6 Nov 2008 17:06:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081106160641.GA26883@thorin>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
	<20081104153950.GB8894@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
	<20081105095850.GB12677@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B231B721E@orsmsx501.amr.corp.intel.com>
	<20081106150212.GC24460@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C08F@orsmsx501.amr.corp.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <B27EBC40D200ED48A3F4CC2EBEABAE0B2331C08F@orsmsx501.amr.corp.intel.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] PCI serial card support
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
X-List-Received-Date: Thu, 06 Nov 2008 16:07:13 -0000

On Thu, Nov 06, 2008 at 07:28:57AM -0800, Dugger, Donald D wrote:
> The Linux driver has over 600
> lines of customized code for over 100 different devices
> to do this task.  Trying to duplicate that code from
> scratch is rather unfeasible.

Before we continue, did you check if that code in particular is GPLv2 only
or "or later"?  I think most drivers in Linux are in fact "or later".

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


