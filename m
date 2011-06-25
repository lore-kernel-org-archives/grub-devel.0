Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QaJf1-0006v7-JY
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2011 23:35:55 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33407)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <graeme.russ@gmail.com>) id 1QaJex-0006uI-0m
	for grub-devel@gnu.org; Fri, 24 Jun 2011 23:35:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <graeme.russ@gmail.com>) id 1QaJer-0005Aa-Kb
	for grub-devel@gnu.org; Fri, 24 Jun 2011 23:35:50 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:34133)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <graeme.russ@gmail.com>) id 1QaJer-0005AN-7b
	for grub-devel@gnu.org; Fri, 24 Jun 2011 23:35:45 -0400
Received: by pwi12 with SMTP id 12so2608300pwi.0
	for <grub-devel@gnu.org>; Fri, 24 Jun 2011 20:35:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=ZNfj38vjng31wYnmusRHjtqGdgLGSYjP7VS4fFqjvgs=;
	b=Aohh5eJvTZO0eRqGnyLUmfYZvN3htkFkVpGpReF6FOcQ2VN1cSBPrDI6VIIjs3gtaV
	kxkuzxDFSW+hhKI0VxPp2KFfFbQsjbzpxs5bdup8DUCnyXdEG/GDJWkVqkWi1DVf1BCP
	sF9AtdRiweW5X7BSJzrcfsh6OcVLW8kk5VdWM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	b=HQfWvNVyVXiH6ncR8GIJWwVUumcxfJHPIaNoutG2mgcs2Usxe+cW9Jyv8xXhLkffnu
	eu/eYGnTlpCCia7GZnQV6IDyqf56RaBvWEhcvSXWBl3z8E1aEbJk1zTcNQ2WAcoxxg+J
	yeXfMeQooH3bm/D5LRruKD4uK8SM3bnJkqLTo=
Received: by 10.68.42.42 with SMTP id k10mr2127560pbl.125.1308972944137;
	Fri, 24 Jun 2011 20:35:44 -0700 (PDT)
Received: from [10.1.1.12] (d122-104-32-184.sbr6.nsw.optusnet.com.au
	[122.104.32.184])
	by mx.google.com with ESMTPS id n8sm2529695pbh.57.2011.06.24.20.35.41
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 24 Jun 2011 20:35:43 -0700 (PDT)
Message-ID: <4E05578B.7070908@gmail.com>
Date: Sat, 25 Jun 2011 13:35:39 +1000
From: Graeme Russ <graeme.russ@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.17) Gecko/20110424 Thunderbird/3.1.10
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: Contribution: a file loading module
References: <BANLkTikOnfjuu-7z-pYDFQuA-J2gpkUDPg@mail.gmail.com>
	<4E035EF8.8050803@gmail.com> <4E0546CA.9070704@gmail.com>
	<4E055499.1030207@gmail.com>
In-Reply-To: <4E055499.1030207@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Pierre-Nicolas Clauss <pini@tuxfamily.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 25 Jun 2011 03:35:53 -0000

Hi Vladimir,

On 25/06/11 13:23, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> This is perfectly accomodated by multiboot specification. Just add a
> small structure somewhere in the first 8K of the file and your image is
> multiboot-compliant.

Thanks for the advice, but I have a few questions (please excuse any that
appear really 'newby')

 - What GRUB command(s) would I use to load & run the image
 - How do I specify where in memory the file is loaded?
 - Is there a 'quick and dirty' document on how to create a multiboot
   header which GRUB can load?

Regards,

Graeme

