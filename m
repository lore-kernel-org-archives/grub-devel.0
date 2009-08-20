Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me4gS-0003ci-Dk
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 06:15:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me4gP-0003b4-LB
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:15:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me4gK-0003Y2-ML
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:15:48 -0400
Received: from [199.232.76.173] (port=33108 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me4gK-0003Xz-Hb
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:15:44 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:51293)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Me4gJ-0007Xl-RQ
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:15:44 -0400
Received: by fxm26 with SMTP id 26so4103124fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 03:15:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cW/U6mGpBOezakDyhwNSc+mafuUqCfHJBeZ/0itpw7k=;
	b=TWxbop3/s0K48dQ8HO8ekaSjxdD321CiGEMWBHl0hc/EqRwsIH9lobD9uJcjKd+Hnc
	ZXIMKL2QTxGp294CN8R9p1L8DN2oQABwTPgL4o0fSXpq456Q1bGc0W7HJaaU3wCtJg+w
	PHuSskZDEgcpiGXMrFeXoe8ZTES5KueBD31JI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=DQDvDKBs6wmJXyGEODyyo6jWW3a8y1bzrkdi+YzDB5DF+87+Ih8KiVZZGEv3468029
	ZOqCAu1mlM10lsKr94ovmbWpmf1TkuG1R6Zq1QfITYvNXrCWYSqlZ5xsc4TBtwzftiae
	nol3AjlQiRbFc2bswZQuWEnfadANYX4mimxzQ=
MIME-Version: 1.0
Received: by 10.204.24.130 with SMTP id v2mr5970833bkb.33.1250763342833; Thu, 
	20 Aug 2009 03:15:42 -0700 (PDT)
In-Reply-To: <200908200938.26095.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<20090819201340.GG3561@mammon.mene.za.net>
	<d7ead6de0908191325j2c4bed9ela14332828d7cadab@mail.gmail.com>
	<200908200938.26095.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 12:15:42 +0200
Message-ID: <d7ead6de0908200315w75fb7e48wf95786f446f2976d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Thu, 20 Aug 2009 10:15:50 -0000

On Thu, Aug 20, 2009 at 9:38 AM, Michael Gorven<michael@gorven.za.net> wrote:
> On Wednesday 19 August 2009 22:25:00 Vladimir 'phcoder' Serbinenko wrote:
>> > 99% of people with this use case are not going to put their BIOS chip in
>> > concrete. Configuring a TPM chip a lot easier.
>>
>> 98% of people in this case don't really care if they are secure or not.
>
> I said "with this use case".
It's also what I meant. Most sysadmins just need someone to blame if
it goes wrong.
>
>> >> Then I wait that you enter you password and leave machine unattended
>> >> and execute my cold boot attack. If you never left machine unattended
>> >> you don't need a chip to ensure the integrity.
>> >
>> > That's a completely different issue which you don't have a solution to
>> > either.
>>
>> And which makes all the hassle around TPM worth nothing
>
> Cold boot attacks can be mitigated somewhat because the BIOS would be
> configured to only boot from the harddrive. The BIOS would have to be reset
> before booting from another device, but this would break the trusted path
> which means that it has to happen during the attack itself.
It just means one needs to move memory to another computer.
>
> Michael
>
> --
> http://michael.gorven.za.net
> PGP Key ID 1E016BE8
> S/MIME Key ID AAF09E0E
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


