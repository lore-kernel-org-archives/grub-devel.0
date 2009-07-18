Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSIYi-0007OO-8X
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 18:39:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSIYh-0007M0-1e
	for grub-devel@gnu.org; Sat, 18 Jul 2009 18:39:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSIYc-0007IO-4a
	for grub-devel@gnu.org; Sat, 18 Jul 2009 18:39:10 -0400
Received: from [199.232.76.173] (port=45436 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSIYb-0007IL-Vp
	for grub-devel@gnu.org; Sat, 18 Jul 2009 18:39:06 -0400
Received: from mail-gx0-f219.google.com ([209.85.217.219]:51121)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <j.auricchio@gmail.com>) id 1MSIYb-0001ZT-MD
	for grub-devel@gnu.org; Sat, 18 Jul 2009 18:39:05 -0400
Received: by gxk19 with SMTP id 19so2715614gxk.18
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 15:39:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:sender:received:message-id
	:from:to:in-reply-to:content-type:content-transfer-encoding
	:mime-version:subject:date:references:x-mailer;
	bh=75w0eT1lJqyIKxTAp69BffYaKwDA/6KzhdLsc9qbn7k=;
	b=ogielUINCEHgWNLagZeyV1iJtP5euzMN0trLnjnl2R4iKQdK4nVxIa60zR2LPVEfRF
	3smrOywwC8BfnAtRVmK8l+OpLW9GEjuud0kPuG0sTdhf0QA9ve/3guYgikTxBaG4pgAP
	NCMUfZX1urxlxwTQm7iP88ahCqeyLmLIjs4JA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=sender:message-id:from:to:in-reply-to:content-type
	:content-transfer-encoding:mime-version:subject:date:references
	:x-mailer;
	b=LEOOJTXYR/lVvVhK+BOkS2KrsZJOuRvSuCBJDhw3osWNlb48vNf10ExoP03QSYBWQn
	LXtV6167zJ+WiIFNt8cMvTtsGkFmhkJ905iudBdJ42t8hjrq+0mDMK1/xnys4/VEW3VK
	FN/x6xgR8huvyhkqTbGSQSeviXsfecHSx7fnc=
Received: by 10.100.120.5 with SMTP id s5mr3592697anc.168.1247956745206;
	Sat, 18 Jul 2009 15:39:05 -0700 (PDT)
Received: from mail.definitelynotsafe.com (cpe-66-75-249-204.san.res.rr.com
	[66.75.249.204])
	by mx.google.com with ESMTPS id c37sm419779ana.2.2009.07.18.15.39.03
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 18 Jul 2009 15:39:04 -0700 (PDT)
Sender: Joe Auricchio <j.auricchio@gmail.com>
Received: from [10.24.0.125] (unknown [10.24.0.1])
	(Authenticated sender: jauricch)
	by mail.definitelynotsafe.com (Postfix) with ESMTPSA id 9872916D89
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 15:38:28 -0700 (PDT)
Message-Id: <0CC61931-97E9-4B53-8B86-37129AE84218@gmail.com>
From: Joe Auricchio <jauricchio@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090718185800.GJ8867@thorin>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sat, 18 Jul 2009 15:39:00 -0700
References: <8FB98151-B0A2-4308-A065-15607AE9E8D8@gmail.com>
	<20090718185800.GJ8867@thorin>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Clear out gfxterm's virtual text_buffer - fixes junk at
	end of lines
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
X-List-Received-Date: Sat, 18 Jul 2009 22:39:11 -0000


On 18 Jul, 2009, at 11:58 , Robert Millan wrote:
> On Sat, Jul 18, 2009 at 12:15:04AM -0700, Joe Auricchio wrote:
>>
>> This fixes a 100% reproducible and very annoying bug I've found:  
>> Switch
>> to gfxterm and until your clear the screen or scroll, the last  
>> position
>> of every line has a random junk character in random foreground and
>> background color. I believe the root cause is that the  
>> virtual_screen's
>> text_buffer is uninitialized; as the cursor reaches a new position,  
>> the
>> uninitialized junk data is drawn to the screen. Really, the entire  
>> screen
>> is junk, but it's never marked dirty so it's never drawn. So let's  
>> just
>> clear out the whole text_buffer when we set up the screen.
>
> But grub_virtual_screen_free() already set the whole structure to 0  
> at the
> beginning of grub_virtual_screen_setup().
>
> Does a zero-filled screen result in garbage, or is something else  
> overwriting
> it?

grub_virtual_screen_free sets all of virtual_screen to 0, but not  
virtual_screen.text_buffer. text_buffer just gets grub_freed. Later in  
grub_virtual_screen_setup, a new text_buffer is grub_malloced. It's  
this new text_buffer that my patch clears out.

-joe



