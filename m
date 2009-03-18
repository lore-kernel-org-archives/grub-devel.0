Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LjsiU-0001la-PY
	for mharc-grub-devel@gnu.org; Wed, 18 Mar 2009 06:09:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LjsiT-0001lB-Nr
	for grub-devel@gnu.org; Wed, 18 Mar 2009 06:09:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LjsiO-0001iQ-Jn
	for grub-devel@gnu.org; Wed, 18 Mar 2009 06:09:40 -0400
Received: from [199.232.76.173] (port=60353 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LjsiO-0001iG-Do
	for grub-devel@gnu.org; Wed, 18 Mar 2009 06:09:36 -0400
Received: from aybabtu.com ([69.60.117.155]:60194)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LjsiN-0003RJ-Us
	for grub-devel@gnu.org; Wed, 18 Mar 2009 06:09:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LjsZT-0008M1-Bg
	for grub-devel@gnu.org; Wed, 18 Mar 2009 11:00:23 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LjsiL-0005EF-13
	for grub-devel@gnu.org; Wed, 18 Mar 2009 11:09:33 +0100
Date: Wed, 18 Mar 2009 11:09:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090318100933.GA20072@thorin>
References: <affa79920808171058s2eee060cub12928ea33b50d82@mail.gmail.com>
	<affa79920808172222j1dd7565bmdcdec43e988e723e@mail.gmail.com>
	<affa79920808220526w8727609x7d5a5e2d62fe431b@mail.gmail.com>
	<affa79920903120149i381f13a6m3131283e0f9b2506@mail.gmail.com>
	<20090313192016.GD17068@thorin>
	<affa79920903161138o580c3216h617cf2666f4df7b7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <affa79920903161138o580c3216h617cf2666f4df7b7@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: precision formatting in grub_printf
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
X-List-Received-Date: Wed, 18 Mar 2009 10:09:41 -0000

On Tue, Mar 17, 2009 at 12:08:25AM +0530, Deepak Vankadaru wrote:
> Hi,
> 
> There was a redundant piece of code in the diff file I sent earlier. I have
> removed it and prepared another patch file. I am attaching the same. Please
> use this one instead.
> 
> Following is the changelog.
> 
> Changelog:
> 2008-08-17  Deepak Vankadaru  <deepak.vankadaru@gmail.com>
> 
>        Support for precision formatting in grub_printf
> 
>        * kern/misc.c: modified grub_vsprintf to parse and handle precision
> formatting

Thanks.  Please could you provide this in unified diff format? (diff -u)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


