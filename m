Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NScim-0008HT-PK
	for mharc-grub-devel@gnu.org; Wed, 06 Jan 2010 15:43:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NScil-0008FZ-7V
	for grub-devel@gnu.org; Wed, 06 Jan 2010 15:43:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NScig-00089B-Hg
	for grub-devel@gnu.org; Wed, 06 Jan 2010 15:43:10 -0500
Received: from [199.232.76.173] (port=37241 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NScig-000890-CX
	for grub-devel@gnu.org; Wed, 06 Jan 2010 15:43:06 -0500
Received: from mail-yw0-f177.google.com ([209.85.211.177]:48515)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NScif-0007sT-UZ
	for grub-devel@gnu.org; Wed, 06 Jan 2010 15:43:06 -0500
Received: by ywh7 with SMTP id 7so9029770ywh.24
	for <grub-devel@gnu.org>; Wed, 06 Jan 2010 12:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=L31KwjTcO3ACWmXp0N4XLQRJSEHaXs/AFlqYOoIjGwY=;
	b=kTZeTGzkIdSqS1nZcOx5G/Ug7hkbVIfXqfCI0vGrjuFdo+3pCcB93+QcmCNS+uoeWx
	hmowD6ikHtl4hu253C3KodI2LOotraTjnpS9D3wYnPE192YNfrpsAIhVBpPFMaONWpqw
	LBn8HA8nUYCLg9oQ1DGAsKV0zK6IsPkvGe59c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=rLpGPlDcsbnMDID9Kq1DQddN8QdV/Wwa52DBYzPLKkYuK9SxKAhbnzIGUxOqh7KDu7
	AUeeRqamG26dNab4MzaPAMFnEb5P8+K4i6/9oNkL7XygZtT6o6fuU1vzWj64jA1cvBjE
	grx3FjiEduImUGAsn1ZYdecktVwETBdPK2RgY=
Received: by 10.150.129.25 with SMTP id b25mr618801ybd.308.1262810584965;
	Wed, 06 Jan 2010 12:43:04 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 36sm8390193yxh.49.2010.01.06.12.43.03
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 06 Jan 2010 12:43:03 -0800 (PST)
Message-ID: <4B44F5D7.5000903@gmail.com>
Date: Wed, 06 Jan 2010 14:43:03 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B44EF19.7040504@gmail.com>
In-Reply-To: <4B44EF19.7040504@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [BRANCH] Bidi support.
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
X-List-Received-Date: Wed, 06 Jan 2010 20:43:11 -0000

Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Hello, all. I'm here to announce initial bidi support in one of my
> branches, namely people/phcoder/bidi. 

Looks very nice.

Is there a location where the grub.cfg file that generated the image can 
be viewed?

   -- Bruce


