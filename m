Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWt5p-0008N6-AS
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 10:28:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWt5n-0008Jr-C1
	for grub-devel@gnu.org; Fri, 31 Jul 2009 10:28:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWt5i-0008An-FZ
	for grub-devel@gnu.org; Fri, 31 Jul 2009 10:28:18 -0400
Received: from [199.232.76.173] (port=33854 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWt5i-0008AH-5o
	for grub-devel@gnu.org; Fri, 31 Jul 2009 10:28:14 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:58088)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MWt5h-0002l5-NF
	for grub-devel@gnu.org; Fri, 31 Jul 2009 10:28:13 -0400
Received: by rv-out-0708.google.com with SMTP id f25so974274rvb.6
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 07:28:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=7ic1FAeoHotVQxgusEuBiVaooLw05OpptC4GTM9GS2k=;
	b=Jdc2mKi6O9Zpq5LFjCgP1qrXGaJyOIKtXdJ1oMNWp+CRKsiIO2x7QOPKq3x2FE2Nw2
	D2Uh1AZ6ueB8OcOXAnb1hZQTJqgSPmmGWLJ8uHp01PX97W636cguYtN7hhOT0aOLI9t8
	VUIPG/ms+whKN3RDsvCTELSiFOkGSC37EDSio=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=eCcsRM2kvwTlUM4lf/0IQOlG9dqXCIrleNr56+tx1+lAM7ko8dXbQvsSOvkLxYOeiK
	sA9CJP+8ueXxJNjLeV3LrUOf44cqaqF6GBt3FBJ1iwSmVcYclyb+8mt4MqmMURqaAyui
	QVxjaMCtTScelIjdQ6S2mILVhRvE5aC0q55Ag=
MIME-Version: 1.0
Received: by 10.141.36.18 with SMTP id o18mr2026146rvj.233.1249050492705; Fri, 
	31 Jul 2009 07:28:12 -0700 (PDT)
In-Reply-To: <1249015273.6669.23.camel@ct>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
	<ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
	<1340f8530907271358g2634fe16w15d4297b1b8f30df@mail.gmail.com>
	<ca0f59980907272027o6fb0df5fk640cd35e79ce6a5f@mail.gmail.com>
	<ca0f59980907280657n7d7dc65ay50b98595be9ace8@mail.gmail.com>
	<ca0f59980907280815x17dfd0bdg4d987736250b7555@mail.gmail.com>
	<1249015273.6669.23.camel@ct>
Date: Fri, 31 Jul 2009 22:28:12 +0800
Message-ID: <ca0f59980907310728r554876e1u4a72236f3b060b58@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Fri, 31 Jul 2009 14:28:20 -0000

Hi,

Committed, grub-probe now now uses space as separator instead of newline.

-- 
Bean


