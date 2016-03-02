Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1abCAc-00058C-S2
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 14:10:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40912)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1abCAZ-00056P-RD
	for grub-devel@gnu.org; Wed, 02 Mar 2016 14:10:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1abCAV-00041u-2E
	for grub-devel@gnu.org; Wed, 02 Mar 2016 14:10:47 -0500
Received: from mail-lf0-x22b.google.com ([2a00:1450:4010:c07::22b]:35869)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1abCAU-00041a-Na
	for grub-devel@gnu.org; Wed, 02 Mar 2016 14:10:42 -0500
Received: by mail-lf0-x22b.google.com with SMTP id l83so94240118lfd.3
	for <grub-devel@gnu.org>; Wed, 02 Mar 2016 11:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=4ceRdCG518pIHVKv1cHgaT62xzEhXvzf+pgz+G+rp1U=;
	b=BKB7njoOfm8ijcHOlGS8e70pkyUhAMPqLHO0HLzZoGBALRfAWW7QimZm90I7cVUXla
	CXx6DHDkHcSx+EW3h7o6qm0dmNbPgPmfn7Kh9R/E/vD5e1ZnvILgpWMO+Apl7Y+fLfQ7
	6Dd/o40uf09WQ0iPG2gSQHktwwW+4CY5VUkWLfYSO9cJJS2faH/7ZudgKiC495QgKz2b
	O0awf1HqPnKgf+dIEw7qBqLEwbXcw5O+RqDQwq48n/kBzJs57hSRbw97KwtZcKl6Bj/D
	NmhZuUqTOGODlQPh9TVh3mRlaWxkoUskjhE7E5Z/FP/8E6eF8291jGdradsXfK+s88Dd
	O8ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=4ceRdCG518pIHVKv1cHgaT62xzEhXvzf+pgz+G+rp1U=;
	b=a7HrvS60kBrGq1PvBf2YlEOQ8mTMcs+WmEfB9sfOABF9ZOAISoRRgQw7KlpPLemS+F
	85QirjQ+NswYB6cMXAwgiLFRnDR5bsMCb35bnD7YVgB2+BFGmg7Oe9OaPzguQh0jTNR/
	QBuBOhb3HHVDKncyPAhr6NjpiPbvw47WdmqfGPlIx6OObbZUpJvVnF2eHZ6eOUTqy8u8
	b2yRExQkBtqCBXulJV1oXwZmdak/tvuS9CX8gK+ZjmIEOuFz+nkuoUWMcTKu8j2S5YXY
	n2CPvqEjZT/jlUyZ9lE8YQsvd91XXzyBFBF3jSJKy6+gNtd3lpNq/viwEvqOk5IKIn5+
	f93Q==
X-Gm-Message-State: AD7BkJLZg5x7DEkGMOm8yLzeWlvHNxIDNfDMJgA8/HkRtyXxl3znna1AZRP6aVtFrqeVHg==
X-Received: by 10.25.135.198 with SMTP id j189mr11030138lfd.84.1456945841955; 
	Wed, 02 Mar 2016 11:10:41 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159]) by smtp.gmail.com with ESMTPSA id
	iy8sm5643177lbc.20.2016.03.02.11.10.40
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 02 Mar 2016 11:10:41 -0800 (PST)
Subject: [2.02] Re: [PATCH v5 1/2] Define the SMBIOS3 entry point structure on
	EFI
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <87ziuv9oxd.fsf@gmail.com>
	<CAEvUa7n=T=vpKw1D3xc5g9mK72a4qZ_bAfJNWBFRpLww3zpmRA@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56D73AB0.6060001@gmail.com>
Date: Wed, 2 Mar 2016 22:10:40 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <CAEvUa7n=T=vpKw1D3xc5g9mK72a4qZ_bAfJNWBFRpLww3zpmRA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22b
Cc: Vladimir Serbinenko <phcoder@gmail.com>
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
X-List-Received-Date: Wed, 02 Mar 2016 19:10:49 -0000

29.02.2016 15:36, David Michael пишет:
> On Sat, Feb 20, 2016 at 2:12 PM, David Michael <fedora.dm0@gmail.com> wrote:
>> This adds the GUID and includes it in the lsefisystab module.
> 
> Pinging to check if these two can make it into 2.02.

Fine from my side.

> 
> Side note:  I was trying a CoreOS snapshot the other day and noticed
> they've applied these patches, so here is another use case for them.
> 

Would be interesting to see real usage examples.

> https://github.com/coreos/scripts/commit/1f7c749b2d9693bf6a85bcbdea7b8dd4065a0924
> 
> Thanks.
> 
> David
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


