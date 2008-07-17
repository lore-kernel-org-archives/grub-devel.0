Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJK33-0003bZ-3F
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 23:20:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJK30-0003bE-L1
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:20:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJK2z-0003b1-LZ
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:20:49 -0400
Received: from [199.232.76.173] (port=37212 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJK2z-0003ay-GV
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:20:49 -0400
Received: from ag-out-0708.google.com ([72.14.246.241]:47287)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJK2z-0004Ba-5S
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:20:49 -0400
Received: by ag-out-0708.google.com with SMTP id 31so4647310agc.10
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 20:20:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=iRs9PU6fIMrupPzTBClLOnBkwhTXeT6NpsF31kvuCKE=;
	b=lAoQCqCmpQ4tNCE3XvLeUY6hVnhTkLt8g1cq2wpjFVssCaL43wfu1rrFA543eexWh1
	WXdCkbggNzvLKt4Ql1U5JJGAcoEYnij/FwZbcOA2EfnfBc/Gv/kSgydI7EfrhGhD6/9G
	DVe8IZSXeGxH+m/193iG3T/8PZAIDpGeqD0cE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=VSh7G98i5GhKAzDYF6Fz2rAREcclshtwBeje/Pup882uxdDvVfzpqAtcBd9FK7CsuQ
	Q2YaQeOLxjVLWbgJpFdhNar/DKKW7+hYXm9HDR9GmAuvsf8kn8ejbcW6wlBZO7bHfYEr
	G1Xdume3eLTwAusrilZHfiDkd36ncVFG3fwPY=
Received: by 10.110.43.20 with SMTP id q20mr698721tiq.14.1216264847733;
	Wed, 16 Jul 2008 20:20:47 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 16 Jul 2008 20:20:47 -0700 (PDT)
Message-ID: <ca0f59980807162020w49de165fhfcbdce99736d76c@mail.gmail.com>
Date: Thu, 17 Jul 2008 11:20:47 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1216160633.8266.19.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200807130354.44386.okuji@enbug.org> <1216039065.9995.28.camel@dv>
	<200807152302.44888.okuji@enbug.org> <1216160633.8266.19.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: subversion repository structure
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
X-List-Received-Date: Thu, 17 Jul 2008 03:20:51 -0000

On Wed, Jul 16, 2008 at 6:23 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Tue, 2008-07-15 at 23:02 +0200, Yoshinori K. Okuji wrote:
>
>> I don't agree on this. GRUB Legacy and GRUB 2 are developed fully
>> independently (if any). If we follow your way, the repository would look like
>> this:
>>
>> branches/
>>   grub-legacy/
>>   prepare_0_97/
>>   prepare_0_98/
>>   prepare_1_98/
>>   prepare_1_99/
>>   ...
>>
>> I feel that this has no logical structure. When we make a branch for GRUB 2,
>> we put it under branches, when we modify the "trunk" of GRUB Legacy, we do
>> under branches, when we make a branch for GRUB Legacy, we use branches...
>
> Yes, that's my suggestion.  I understand that you may feel uneasy about
> it, but I don't think we are going to do many releases from the legacy
> branch, maybe one or none at all.
>
> It's OK to have stable and development branches.  grub-legacy is
> essentially our stable branch, even though it didn't start as a branch.
>
> CVS is inherently asymmetric.  Certain things just don't work on
> branches the way they work on trunk.  That's why it was reasonable to
> avoid branches with CVS for anything but release preparation.
>
> Subversion is (more) symmetric.  It's possible to develop on any branch,
> check the entire history of files, merge changes from other branches.
> Separating trunk from other branches in the standard Subversion
> repository layout is primarily to give comfort to CVS users, who are
> used to having one trunk with a special status.
>
> We could have GRUB 2 under branches too and have no trunk.  But having
> GRUB 2 as the trunk gives us the standard layout, which is a good thing.
> In any case, I think it's better than any of the "two-headed" solutions.

Hi,

If we're using branches, I suggest the following layout:

branches
   grub-legacy
trunk
tags
  grub-0.97
  grub-1.96
  ...

trunk is grub2, the current develop branch, and grub-legacy is under branches.

-- 
Bean


