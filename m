Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOpUc-0007UT-FJ
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2008 02:23:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOpUb-0007UO-80
	for grub-devel@gnu.org; Tue, 12 Feb 2008 02:23:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOpUa-0007UC-RI
	for grub-devel@gnu.org; Tue, 12 Feb 2008 02:23:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOpUa-0007U9-Og
	for grub-devel@gnu.org; Tue, 12 Feb 2008 02:23:48 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JOpUa-0002Fq-Ee
	for grub-devel@gnu.org; Tue, 12 Feb 2008 02:23:48 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id BFF643D92A
	for <grub-devel@gnu.org>; Tue, 12 Feb 2008 08:31:10 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 12 Feb 2008 08:23:47 +0100
User-Agent: KMail/1.9.4
References: <20080212005113.nlirwi2ko4gkg80s@webmail.spamcop.net>
In-Reply-To: <20080212005113.nlirwi2ko4gkg80s@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200802120823.47250.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Rename update-grub to grub-update?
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
X-List-Received-Date: Tue, 12 Feb 2008 07:23:49 -0000

On Tuesday 12 February 2008 06:51, Pavel Roskin wrote:
> Hello!
>
> All grub binaries installed in $prefix/bin and $prefix/sbin start with
> "grub-" except mbchk and update-grub.  mbchk is probably not meant to
> be grub specific, but update-grub is.
>
> I think it would be logical to rename update-grub to grub-update. 
> Objections?

If you rename it, I want to select a more appropriate name, such as 
grub-update-config. The current name doesn't tell me what it will update.

Okuji


