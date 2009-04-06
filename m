Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lqruw-0000KZ-Az
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2009 12:43:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lqruu-0000KA-3v
	for grub-devel@gnu.org; Mon, 06 Apr 2009 12:43:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lqruo-0000JP-Jc
	for grub-devel@gnu.org; Mon, 06 Apr 2009 12:43:22 -0400
Received: from [199.232.76.173] (port=47601 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lqruo-0000JI-DA
	for grub-devel@gnu.org; Mon, 06 Apr 2009 12:43:18 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:13464)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lqrun-000663-Sn
	for grub-devel@gnu.org; Mon, 06 Apr 2009 12:43:18 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1852143tia.10
	for <grub-devel@gnu.org>; Mon, 06 Apr 2009 09:43:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Vw7C8+Ldml+ujz6KIKzeaz3o20IqYb86KiYc98Qvpn4=;
	b=RaMGJdfWQBBESzasFhkV+eIuBcb5QIe1U5qJZZe/Q1XqOoDl0pim+WoORwh9hA51b4
	mZDNFccssiAI3KiYlfdbBuiTYiM+Vb8inUFwhR6jOnaYmVow4zIVh+RHTIbErpg80gh6
	KSTKPv6kPnvsbQ8m9zroGw702LjFE6udvrzxM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=B8hgfP9e53q7DQwSc1l0xDvqz1OXmWqFwiy7/19DqZ3bN1Ad5LtQasOU4cT7r15ULb
	gB0sq3xBizgxtXtYrRtOAISJJDWIo2KWrTPIg0J1N/B8scN7hUcHNxBQ0MN71EbW+ubv
	cIblLnXUP+1Wq1u3N+TcADDpSU/c5YnIPUty8=
MIME-Version: 1.0
Received: by 10.110.93.8 with SMTP id q8mr6724712tib.21.1239036197278; Mon, 06 
	Apr 2009 09:43:17 -0700 (PDT)
In-Reply-To: <ca0f59980904040553l373bdd4blcec0379fd5af4de7@mail.gmail.com>
References: <200904041830.27016.okuji@enbug.org>
	<ca0f59980904040553l373bdd4blcec0379fd5af4de7@mail.gmail.com>
Date: Tue, 7 Apr 2009 00:43:17 +0800
Message-ID: <ca0f59980904060943v5a5dc23aj20086b88f653bb50@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: no commit allowed under discussion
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
X-List-Received-Date: Mon, 06 Apr 2009 16:43:24 -0000

On Sat, Apr 4, 2009 at 8:53 PM, Bean <bean123ch@gmail.com> wrote:
> On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
>> I've undone r2063, since we're still discussing how to / not to split modules.
>> Bean, you must respect teamwork. If you are unable to follow such a
>> fundamental rule, I will have to disable your permission.
>
> Hi,
>
> I thought the previous mail is about replacing grub_printf with
> grub_dprint, I'm ok with that. This patch has been in mail list for
> sometime, it is essential to get a working display in intel macs.

Hi,

How about this patch ? The split is necessary as it introduces new
command loadbios and fakebios that uses the fake_bios_data function,
and it would be ugly to put them all inside linux.c.

-- 
Bean


