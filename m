Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1Nmn-0007Hv-EH
	for mharc-grub-devel@gnu.org; Fri, 23 Oct 2009 13:18:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1Nml-0007Gy-8j
	for grub-devel@gnu.org; Fri, 23 Oct 2009 13:18:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1Nmg-0007FC-8b
	for grub-devel@gnu.org; Fri, 23 Oct 2009 13:18:42 -0400
Received: from [199.232.76.173] (port=48253 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1Nmg-0007Ez-2R
	for grub-devel@gnu.org; Fri, 23 Oct 2009 13:18:38 -0400
Received: from mail-ew0-f228.google.com ([209.85.219.228]:36610)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N1Nmf-0001Qx-QP
	for grub-devel@gnu.org; Fri, 23 Oct 2009 13:18:37 -0400
Received: by mail-ew0-f228.google.com with SMTP id 28so3170501ewy.42
	for <grub-devel@gnu.org>; Fri, 23 Oct 2009 10:18:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=tO0+3hogMQgHz7dMI+2G5URjN6AG+qDDJcVpIvCMDTc=;
	b=t15u0xZyUMZLq32z9rA1EI3vDKYx+0YEA0Vq+kFGpeerWgMuBhWgOIsfU01VTMVfGn
	kxkvOBTcgUFabXpYiUe0ko9hcdQTAWJs+bmf5UYlW8CaLWGgH+MI8Rw+SqtfWm5NfolE
	0ZEDcfN2fAD0d/OIYw7GeqYeEflB3ECS7qiBA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=rzxjX5kNTa1/tQsKNPz+uVLrPtbLI8D93X1MzoszeWvs78aqYpsdyWmadEPs580WHl
	Aqbhh1QIgMY3pcwnR9u+qX1hErBWCDsXTb3HK1iAPc3JpQ9PAp51rmr4AQJ5woLmompr
	Lkd8AkbFSV0hiWiUxeCf9tUh6w94iAe4YuGOE=
Received: by 10.211.154.18 with SMTP id g18mr909924ebo.65.1256318317458;
	Fri, 23 Oct 2009 10:18:37 -0700 (PDT)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 7sm6529043eyb.32.2009.10.23.10.18.35
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 23 Oct 2009 10:18:36 -0700 (PDT)
Message-ID: <4AE1C046.8000404@gmail.com>
Date: Fri, 23 Oct 2009 16:40:06 +0200
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20091022203206.GA6773@thorin>
In-Reply-To: <20091022203206.GA6773@thorin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: bazaar mirror available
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
X-List-Received-Date: Fri, 23 Oct 2009 17:18:43 -0000

Robert Millan wrote:
> Hi,
>
> As you may have noticed, a GNU Bazaar mirror of SVN trunk is now available.
> It can be accessed via:
>
>   bzr branch http://bzr.savannah.gnu.org/r/grub/trunk
>
>   bzr branch sftp://<membername>@bzr.savannah.gnu.org/srv/bzr/grub/trunk
>
> It'll be regularly resynced to latest SVN.
>
>   
What's preventing of using it as a main repository? This should allow
easy resync


-- 
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 




