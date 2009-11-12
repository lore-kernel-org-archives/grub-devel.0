Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8cWz-0000Qi-Nt
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 11:28:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8cWx-0000QC-4G
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:28:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8cWq-0000Jq-VZ
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:28:17 -0500
Received: from [199.232.76.173] (port=37742 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8cWq-0000Jj-Ti
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:28:12 -0500
Received: from mail-iw0-f174.google.com ([209.85.223.174]:39989)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N8cWq-0007MN-8S
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:28:12 -0500
Received: by mail-iw0-f174.google.com with SMTP id 4so1775991iwn.14
	for <grub-devel@gnu.org>; Thu, 12 Nov 2009 08:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=uzZekZucNiECtLbPtAPpExyuL39xTUwWZn+0s7PGFkM=;
	b=P04ggaIq8zuxs8v7ToUBSUYmi+SeFoKwQx3+SYt1r9Im7qf+Dhze7qHIslykx6CmV5
	8OaRsvnn5aSOtmZEE2lyM6niUBQ0/aJdnUz6bjcQZrdT9L2ttfhDOXoIwiGL2O6qgqUZ
	toH11XyLMSLiPeoI7XCXwJWedLwoPUHMoaQ44=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=cvAHiPKfO2uiwqZnhz/9Zy7BSOUt/vKzIKD5cNJLWZ6hrwejRQOPZ431+fIuna28wj
	Ne/+o42WPyy4Wj4Gp1FHo3zaGT9OV+5eQJ5l8TKaaJReJX32vbkvXsqqTmDNC40YB3b4
	YasHGdu91Yl2PEmmxSJ9jrnARNDOldT2pLeI0=
MIME-Version: 1.0
Received: by 10.231.20.230 with SMTP id g38mr817147ibb.49.1258043289930; Thu, 
	12 Nov 2009 08:28:09 -0800 (PST)
In-Reply-To: <275d99b10911120804j82b12b2t22ee62bae4234eec@mail.gmail.com>
References: <4afb3221.9b53f10a.1271.ffffa3c5SMTPIN_ADDED@mx.google.com>
	<275d99b10911120804j82b12b2t22ee62bae4234eec@mail.gmail.com>
Date: Fri, 13 Nov 2009 00:28:09 +0800
Message-ID: <ca0f59980911120828r5ce4afc0t37bb76755d4538be@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 69, Issue 28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 12 Nov 2009 16:28:19 -0000

On Fri, Nov 13, 2009 at 12:04 AM, Battail Yannick
<yannick.battail@gmail.com> wrote:
>> Hi,
>>
>> I just upload a ppa package for my experimental branch. The address is
>> as follows:
>>
>> deb http://ppa.launchpad.net/bean123ch/burg/ubuntu karmic main
>> deb-src http://ppa.launchpad.net/bean123ch/burg/ubuntu karmic main
>>
>> BTW, I also create a theme package contain three themes, proto, ubuntu
>> and winter. The resource file are based on Colin's menu demo:
>>
>> http://grub4dos.sourceforge.net/themes.tar.bz2
>>
>> Detail information can be found at the documentation page:
>>
>> https://help.ubuntu.com/community/Burg
>>
> Good job !
>
> Does burg has lua?

Hi,

I plan to reintegrate the lua script engine into burg soon.

-- 
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


