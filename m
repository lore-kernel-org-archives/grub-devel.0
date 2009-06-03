Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBmcU-0001R1-Lu
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 05:18:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBmcR-0001OV-DZ
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:18:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBmcM-0001LJ-Ky
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:18:46 -0400
Received: from [199.232.76.173] (port=35211 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBmcM-0001LG-AQ
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:18:42 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:40265)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MBmcL-00074Z-UB
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:18:42 -0400
Received: by fxm17 with SMTP id 17so9974032fxm.42
	for <grub-devel@gnu.org>; Wed, 03 Jun 2009 02:18:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=aRzrf8n8H87R4JcPxx3lA1VaGi6R/drC8hxO6P6+8+U=;
	b=LYHXwe2u1n3RWT1iLIN4mWU8aae+Nlo3c4iydyuE9h4r3/RoPvX+NCR8zv2ULL/7BO
	UAVXGR3gy9nRAn52ot/7RNoCWeN2nCT1TBT5lxVMykriMEsGt7/wyr+IZxeeKO4MhC8c
	ciPtlpOEP7keSHPyzlLh1kxyaY8Gq/EeJ8ZXE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=cqeFsXbu5h6b6wQy3BI6dqh9Fmrz8y+8EhTv3S1PikA7Idq9ikPvBMhl47PNC0wB3N
	iBn9KXoH3Z4geRmT/2KzcveUXzgJOundyFMIWJw3FBkBvF8+FcE6Nd8g3fWNt1N16g+b
	1NJVF480sW+FD5yBEt+lz5V4i+octoVsQhd68=
MIME-Version: 1.0
Received: by 10.204.117.17 with SMTP id o17mr666400bkq.145.1244020715502; Wed, 
	03 Jun 2009 02:18:35 -0700 (PDT)
In-Reply-To: <1243977135.3400.58.camel@fz.local>
References: <1243937582.3400.15.camel@fz.local>
	<20090602.034859.190478201.davem@davemloft.net>
	<874ouysm05.fsf@xs4all.nl>
	<20090602.135427.236326423.davem@davemloft.net>
	<1243977135.3400.58.camel@fz.local>
Date: Wed, 3 Jun 2009 11:18:35 +0200
Message-ID: <d7ead6de0906030218t721ada46wa95a5df1b1cecd0a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Wed, 03 Jun 2009 09:18:48 -0000

On Tue, Jun 2, 2009 at 11:12 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Dienstag, den 02.06.2009, 13:54 -0700 schrieb David Miller:
>> From: Marco Gerards <mgerards@xs4all.nl>
>> Date: Tue, 02 Jun 2009 17:17:46 +0200
>>
>> > No offense, but didn't Okuji implement more than most of us did?  He
>> > actually wrote all the intial code of GRUB 2 from scratch.
>>
>> RMS did the same for GCC, but now he concentrates his efforts
>> on other activities and doesn't pretend to be the GCC maintainer.
>
>
> Okuji already said once [0] that he could add a new co-maintainer.
> The only reply was from Robert [1] that he doestn't have time.
> I wonder why I didn't reply. Well anyway I would have time but I don't
> think I would be a good GNU maintainer, especially for reviewing other
> patches. Ugh.
If I choose not to accelerate my studies I would have time to be a
co-maintainer. I like gnu and grub2 and hate to see the current state
of things. However I don't think I would be a good candidate: I have
only some knowledge of licensing and have only recently signed the
copyright assignment. If the community disagrees with the last
statement I would be happy to assume this role
>
> [0] http://lists.gnu.org/archive/html/grub-devel/2008-10/msg00114.html
> [1] http://lists.gnu.org/archive/html/grub-devel/2008-11/msg00006.html
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


