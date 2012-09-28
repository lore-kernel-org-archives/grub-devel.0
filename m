Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THZ6V-0005Av-W3
	for mharc-grub-devel@gnu.org; Fri, 28 Sep 2012 07:51:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48845)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THZ6T-00058r-Qi
	for grub-devel@gnu.org; Fri, 28 Sep 2012 07:51:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THZ6M-0007qC-8z
	for grub-devel@gnu.org; Fri, 28 Sep 2012 07:51:33 -0400
Received: from mail-ie0-f169.google.com ([209.85.223.169]:61002)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THZ6M-0007q7-4A
	for grub-devel@gnu.org; Fri, 28 Sep 2012 07:51:26 -0400
Received: by ied10 with SMTP id 10so7907219ied.0
	for <grub-devel@gnu.org>; Fri, 28 Sep 2012 04:51:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=JM+DQjkBaipiUafwrMyYsJHjo4pH/b7DgP6EvvvAJ00=;
	b=qNhTswJPRc2oF746A0jonJF0rFEzzB5FbucOM8x7rrzLIzShrtYhsh3QRNKBQ18Cnw
	xpbWrA5jHbnz17CJ+UkCDfm8KJXZSdp0zm5NCHnWg9sJ3I5RO/2X8PDcBDuGIRzKZ4bx
	STUh34Rxq0yAQZUFSKQ3jI46M5AinYPqm0CiUKlMTrm0QTZVXiYgyezsYRDrbnXlXV3S
	k+t3MtO0V2ncF7SUoyxQCdoNELPjzbtXNvzrCC0BWlKhJub+CmQAtR+x390Lv2nB13W4
	GxSCqVxfHBLmbZL+4uKPEOnK0DzAu5nqvFqOOoGvpjl2Xgpb6DVkaYQilKl/djh+uWFa
	g3MA==
MIME-Version: 1.0
Received: by 10.42.92.17 with SMTP id r17mr5222694icm.39.1348833085578; Fri,
	28 Sep 2012 04:51:25 -0700 (PDT)
Received: by 10.50.186.131 with HTTP; Fri, 28 Sep 2012 04:51:25 -0700 (PDT)
In-Reply-To: <1348762311.31789.YahooMailNeo@web28902.mail.ir2.yahoo.com>
References: <mailman.58.1348761613.15768.grub-devel@gnu.org>
	<1348762311.31789.YahooMailNeo@web28902.mail.ir2.yahoo.com>
Date: Fri, 28 Sep 2012 15:51:25 +0400
Message-ID: <CAA91j0Xsqpu7+CeCzcG_oOUb5Cun8CXmMdZp2CSP8tv6OZfDUg@mail.gmail.com>
Subject: Re: [2.00] grub-install use on UEFI system?
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.223.169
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
X-List-Received-Date: Fri, 28 Sep 2012 11:51:35 -0000

On Thu, Sep 27, 2012 at 8:11 PM, Tom Davies <tomdavies04@yahoo.co.uk> wrote:
>
> Andrey, it might be best to find how to do the changes directly and do the
> other changes that other people have reported at the same time.

Does it require being sworn in on a crossroad under full moon? I hope
no virgin sacrifice is needed, I have aversion to it ...

But seriously, I am not native English speaker so I definitely expect
someone who is to review any documentation submission that goes beyond
obvious typo correction.

And BTW, policy that any new command must be accompanied by respective
documentation snippet would if not reduce, but at least prevent
further growth of GRUB2 undocumented features.

-andrey

