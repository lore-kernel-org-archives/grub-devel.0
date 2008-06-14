Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7MVk-000232-Ge
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 23:33:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7MVj-00022d-4z
	for grub-devel@gnu.org; Fri, 13 Jun 2008 23:33:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7MVg-00021v-NK
	for grub-devel@gnu.org; Fri, 13 Jun 2008 23:33:01 -0400
Received: from [199.232.76.173] (port=36112 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7MVg-00021s-Go
	for grub-devel@gnu.org; Fri, 13 Jun 2008 23:33:00 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:59119)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K7MVf-0006pK-Tr
	for grub-devel@gnu.org; Fri, 13 Jun 2008 23:33:00 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1327570tia.10
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 20:32:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=t6Nfn7zJ5BL/m/BP/E+sJR9+awWanDXGmDm/6GVseUc=;
	b=fDE8Z2cQGVskVG8onlptLpCW99vSeZYtFpJ+9uNlLMCh6jS6h9gX4Fhmr2+AkkG4da
	vMQb3gyIDF6Da9GbzNFsASYgvSKH9otV60Jivlgi2L+R03gkCmYSL+Krf/6AGn6d2bY5
	toO65e4c/vIZmE/6qFGH2e6D+R5lo+Zpa+yFE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=OJ5yvcAUJQxbDIjsbq5dTsUMD2sfUtfYn0+t9wENCBv2TEd8p1087Kc61bdGV8wVgL
	LO0DflOPKmt9sWe0AQKP64a3FTeCYtzv556o1SMOY2m2lsJvkJLRinooeayfW7XCSllJ
	5QrnafWmIry81AeD3gVBybxwxJqo04X54sRWk=
Received: by 10.110.49.6 with SMTP id w6mr2233085tiw.6.1213414378123;
	Fri, 13 Jun 2008 20:32:58 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 13 Jun 2008 20:32:58 -0700 (PDT)
Message-ID: <ca0f59980806132032s8aedf15o38efdb1d1cdad494@mail.gmail.com>
Date: Sat, 14 Jun 2008 11:32:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213389635.22425.11.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<1213372559.29669.14.camel@dv>
	<ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>
	<4852CE60.1060605@isaac.cedarswampstudios.org>
	<1213389635.22425.11.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Sat, 14 Jun 2008 03:33:03 -0000

On Sat, Jun 14, 2008 at 4:40 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Fri, 2008-06-13 at 15:45 -0400, Isaac Dupree wrote:
>> can you send a message when GRUB2 CVS is considered no longer broken for
>> use with ext3? (so I'll know when is a good time for me to install a
>> newer version -- since I'm not in a hurry -- or is it a better bet
>> stability-wise within the next month, to go with a revision from May
>> instead?)
>
> I'm afraid it's not going to work this way.  I can imagine that some
> fixes will be applied, but it's also possible that they will be
> incomplete.  That would require further fixes.  I don't think anybody
> would want to be in the position to announce that ext3 is fixed and then
> announce the opposite, possibly within hours.
>
> The true stability is proven by testing and time.

Hi,

You're right, the journal code is not quite stable right now. Perhaps
we can use variable journal to control it. By default, it's not set so
that journal is disabled. After all, even if the fs is uncleaned, it
can still be bootable. If automatic booting fails, users can set
journal=1 and retry, if they're lucky, it could work without using fs
recover tools.

-- 
Bean


