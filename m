Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQmZY-0004Aq-DE
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 14:17:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQmZX-000496-9G
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:17:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQmZS-000415-Gz
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:17:46 -0400
Received: from [199.232.76.173] (port=48734 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQmZS-00040l-5j
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:17:42 -0400
Received: from wa-out-1112.google.com ([209.85.146.180]:3885)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MQmZR-0000AN-CT
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:17:41 -0400
Received: by wa-out-1112.google.com with SMTP id n7so543802wag.26
	for <grub-devel@gnu.org>; Tue, 14 Jul 2009 11:17:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=z01AlfvfsN1MtjyqQMu4uJzX6zKhAEuhkVIZ5h5mRdo=;
	b=EAcS/NXOsqWh/Q+zYdk4ThWF8SEd0qIBR5OstYKYXoa0rXCldautO5IvdgO16OuFM1
	oJFKYtF1zB/Kco+tiKja0jGDc92FJvjbhDDXfkCHalE6L/MIgXXNmb7OnCM6+ajDIg9L
	BFZZ5aWV1GKhekASzXP0CbUKvwzUP9sf5Iu84=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=piVUcuVTfKgPanxw/yUbQ92UOBv0Bfcga5DBXjfwLdAa3lCL/5IcqXINcXekgiKCEM
	5IJCDTv6yfWv0A4XkapcM3NDRLGiKUmbMW598oZFmtzbiG1+x2iA8IIeu+KDaf0SYlaS
	CAw0h5IQkYlhPpR2wLrtf08kqRDb62Vl856Q0=
MIME-Version: 1.0
Received: by 10.114.58.8 with SMTP id g8mr10077330waa.19.1247595459790; Tue, 
	14 Jul 2009 11:17:39 -0700 (PDT)
In-Reply-To: <1247594966.26209.1.camel@mj>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<20090714175752.GC10523@thorin> <1247594966.26209.1.camel@mj>
Date: Wed, 15 Jul 2009 02:17:39 +0800
Message-ID: <ca0f59980907141117s55a4ba09v1776f34163387e4d@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: please stop this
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
X-List-Received-Date: Tue, 14 Jul 2009 18:17:47 -0000

On Wed, Jul 15, 2009 at 2:09 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Tue, 2009-07-14 at 19:57 +0200, Robert Millan wrote:
>
>> I agree that we have a problem due to lack of leadership, but this is no=
t
>> acceptable. =A0Marco is busy right now (traveling), so please put this o=
n hold
>> untill he's back, then we can discuss it.
>
> I agree that we should not rush with such changes. =A0However, publishing
> patches for discussion and testing is a good thing and should not be
> discouraged.

Hi,

Yeah, I don't mean to push it. In fact, I've created a git repository
for my temporary work

http://repo.or.cz/w/grub2/bean.git

The new object format and library support would be committed there in
case someone is interested.

--=20
Bean


