Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRqEO-0002Ku-MQ
	for mharc-grub-devel@gnu.org; Fri, 17 Jul 2009 12:24:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRqEM-0002K8-Lm
	for grub-devel@gnu.org; Fri, 17 Jul 2009 12:24:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRqEG-0002J9-Pv
	for grub-devel@gnu.org; Fri, 17 Jul 2009 12:24:17 -0400
Received: from [199.232.76.173] (port=41775 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRqEG-0002J4-DB
	for grub-devel@gnu.org; Fri, 17 Jul 2009 12:24:12 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:36677)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MRqEF-0004sP-OD
	for grub-devel@gnu.org; Fri, 17 Jul 2009 12:24:12 -0400
Received: by pxi31 with SMTP id 31so626744pxi.14
	for <grub-devel@gnu.org>; Fri, 17 Jul 2009 09:24:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=L63k0uJ9UKLiL7HulLQ9xjRoW9NXmqQVwWtyQptjDCw=;
	b=WK13akxUTtTUm8xOyY8PxaxbjHSg6dGimKFi9J9QeyIDYdI40y0axw5kDtW8BNTRba
	csxIQ7vSohgjkdLUkjRf9AHihxECQe/ZAgEQYwaVk4A3jhLUaKBvdOjtQU0y6+UopbfD
	/JUL4AeCuywxfQv52NG2oHkxPCQJ95RWiBTnk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=UwC2QnjQeD+dYcA+8rllGkRMOt74MKwK/dsZyUVZpBmnKMpebMyfCS/jp4p4cXYA7q
	U1h4uD3i4sJ4iM6GvjHNQUxW5a8g6M4YdA1aBRoH1Z43NNtiPIUtL9E+7ubzV85Iw6uK
	ur0gMGbjrPFOUhPtc1raRQdxZk0RmnWBSCmfo=
MIME-Version: 1.0
Received: by 10.114.151.13 with SMTP id y13mr710176wad.38.1247847850280; Fri, 
	17 Jul 2009 09:24:10 -0700 (PDT)
In-Reply-To: <1247840671.25608.18.camel@mj>
References: <ca0f59980907170252qca1c4a5vee0ee0855e0f8176@mail.gmail.com>
	<1247840671.25608.18.camel@mj>
Date: Sat, 18 Jul 2009 00:24:10 +0800
Message-ID: <ca0f59980907170924n4459b893ge6bee8e004df14a7@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: New developing branch of grub2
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
X-List-Received-Date: Fri, 17 Jul 2009 16:24:18 -0000

On Fri, Jul 17, 2009 at 10:24 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Fri, 2009-07-17 at 17:52 +0800, Bean wrote:
>> Hi,
>>
>> I've created a repository at GitHub to hold some developing patches,
>> the main repos is at:
>>
>> http://github.com/grub/grub/
>>
>> master is the developing branch, while svn is the mirror of grub2 svn.
>>
>> I also have a forked project at:
>>
>> http://github.com/bean123/grub/
>>
>> The lib branch contains the new object format code.
>
> It's hard to see the unmerged changes in those repositories.
>
> I can tell from my experience with Linux kernel development that
> branches are not used for such efforts. =A0Patches need to be posted,
> reviewed and discussed by others.
>
> Separate branches or repositories are used for subsystems that have
> their own maintainers. =A0That is, there is a repository for wireless
> networking. =A0Patches are still posted and reviewed in a separate list.
> Once they are good, they are committed to the subsystem repository. =A0An=
d
> then Linus pulls from it because he trusts the subsystem maintainers and
> knows that the patches have been reviewed.
>
> When patches are publishing for review, there is incentive for the patch
> author to make changes clear. =A0When the patches are published as a
> branch, chances are that the development will go too far before other
> developers have a look at the code.

Hi,

Thanks a lot for the advice ! The above development modal seems fine,
but github also provides similar technique. Users can work on their
own fork, and then send pull request to other developers whom might be
interested. Then a maintainer can merge them into the main repo. As
grub is relatively small, I think this should be enough.

The subsystem is also nice, but the prerequisite is that grub can
split into different components and compile separately. Right now, the
conf file are central and modules must be compiled at the same time,
this is not good for subsystem.

--=20
Bean


