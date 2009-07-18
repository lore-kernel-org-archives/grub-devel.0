Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSEdu-0004sw-US
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 14:28:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSEdu-0004sH-81
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:28:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSEdp-0004nZ-Lv
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:28:17 -0400
Received: from [199.232.76.173] (port=35459 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSEdp-0004nW-GR
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:28:13 -0400
Received: from aybabtu.com ([69.60.117.155]:52494)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSEdp-0005KP-1c
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:28:13 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSDYN-0003Bf-4e
	for grub-devel@gnu.org; Sat, 18 Jul 2009 19:18:33 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSEdd-0003VH-Vu
	for grub-devel@gnu.org; Sat, 18 Jul 2009 20:28:01 +0200
Date: Sat, 18 Jul 2009 20:28:01 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718182801.GE8867@thorin>
References: <844C0E3A-87BD-4982-9249-520A2B8F431A@zetam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <844C0E3A-87BD-4982-9249-520A2B8F431A@zetam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Support for OSX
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
X-List-Received-Date: Sat, 18 Jul 2009 18:28:18 -0000

On Thu, Jul 16, 2009 at 07:45:44PM +0200, Yves Blusseau wrote:
> Hi,
>
> here's a patch so grub-setup can be compiled and work on MacOSX.
>
> The only problem remaining is trampoline (nested functions), because OSX 
> don't want
> to execute code in the heap.

Hi,

I have some comments (some of them have been brought up already), but my
mail client doesn't represent your attachment as text because it's Content-Type
field is set to "application/octet-stream" (rather than "text/*"), could you
resend it as a text attachment?

Thanks!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


