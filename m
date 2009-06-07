Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDD8x-00028y-DK
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 03:50:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDD8v-00026q-TS
	for grub-devel@gnu.org; Sun, 07 Jun 2009 03:50:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDD8r-00025M-Hf
	for grub-devel@gnu.org; Sun, 07 Jun 2009 03:50:13 -0400
Received: from [199.232.76.173] (port=36034 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDD8r-00025J-CB
	for grub-devel@gnu.org; Sun, 07 Jun 2009 03:50:09 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:64735)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MDD8q-0000ra-Oa
	for grub-devel@gnu.org; Sun, 07 Jun 2009 03:50:09 -0400
Received: from [85.180.4.64] (e180004064.adsl.alicedsl.de [85.180.4.64])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MDD8p0tWL-000dvZ; Sun, 07 Jun 2009 09:50:07 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0906010348n404e046o207766ba3554ac1f@mail.gmail.com>
References: <d7ead6de0906010348n404e046o207766ba3554ac1f@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 07 Jun 2009 09:50:06 +0200
Message-Id: <1244361006.3520.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19Y0FVh2w4KrrpQjUy1V6guWJQrk81Sb17ABbb
	qs4iAL72HWnYZ6Agft17tbpQlx1nMwbil8HQsOg6GZcljJx0gx
	afC1/RIAwsY6XODfDpm1XuTJR4vxwT9
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] savedefault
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
X-List-Received-Date: Sun, 07 Jun 2009 07:50:14 -0000

Am Montag, den 01.06.2009, 12:48 +0200 schrieb Vladimir 'phcoder'
Serbinenko:
> Hello. Here is a long-awaited savedefault patch. Works correctly only
> if my scripting fix is applied

What happens if this is used on RAID?
Especially when the grubenv file is wrapped by the chunksize?
We should consider this if we use saven_env by default.
-- 
Felix Zielcke



