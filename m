Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKDSP-0000XD-GK
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2008 10:30:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKDSN-0000UH-Le
	for grub-devel@gnu.org; Sat, 19 Jul 2008 10:30:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKDSM-0000St-TW
	for grub-devel@gnu.org; Sat, 19 Jul 2008 10:30:43 -0400
Received: from [199.232.76.173] (port=57355 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKDSM-0000Sb-Lm
	for grub-devel@gnu.org; Sat, 19 Jul 2008 10:30:42 -0400
Received: from aybabtu.com ([69.60.117.155]:33044)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KKDSM-0000ov-W4
	for grub-devel@gnu.org; Sat, 19 Jul 2008 10:30:43 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KKDMo-0003zX-17
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:24:58 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KKDRW-0006Go-Cz
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:29:50 +0200
Date: Sat, 19 Jul 2008 16:29:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080719142950.GB23778@thorin>
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<ca0f59980806300306i636b51ffk9906b37a510832f2@mail.gmail.com>
	<87d4lu6cc8.fsf@xs4all.nl>
	<ca0f59980807031142y78218dd6l2cfb14859dabfdb3@mail.gmail.com>
	<87wsk24ww3.fsf@xs4all.nl>
	<ca0f59980807162023j2ec3b8d3v19fda94502cf0c6a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980807162023j2ec3b8d3v19fda94502cf0c6a@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Sat, 19 Jul 2008 14:30:43 -0000

On Thu, Jul 17, 2008 at 11:23:10AM +0800, Bean wrote:
> 
> Hi,
> 
> If no one objects, I'd commit this soon.

Did you test in the situations:

  - core.img is load by grub legacy
  - core.img is load by grub legacy with apple keyboard patch
    (e.g. the version in debian)
  - core.img is load by grub 2

  ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


