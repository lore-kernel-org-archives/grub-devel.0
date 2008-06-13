Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7Cio-0006XF-7Q
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 13:05:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7Cin-0006WE-1R
	for grub-devel@gnu.org; Fri, 13 Jun 2008 13:05:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7Cil-0006VB-9w
	for grub-devel@gnu.org; Fri, 13 Jun 2008 13:05:52 -0400
Received: from [199.232.76.173] (port=50382 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7Cik-0006V0-W2
	for grub-devel@gnu.org; Fri, 13 Jun 2008 13:05:51 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:51160)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K7Cik-0004M3-0R
	for grub-devel@gnu.org; Fri, 13 Jun 2008 13:05:50 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1285594tia.10
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 10:05:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=nRyE/UTem+VtaoFNVFnsXNP86IcuWkZr7mT/82J88U0=;
	b=G8aq2VGchvGZN5NWvZb90S0DwDo+iaKwTtSZ6a2lWzMtbgv3xASJ5v2bUkCqfy1cVC
	pWrfjuJqdtMRSXChfnVkPGEjISnH8iMHYLJdAwXtpnAJ/nYFvyAV8Kd5g8zQSKOfUNao
	Q/A+My+/9nyfQcD9FZz3y5xbUE58ISALk5Uvc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=E08Prgb/17J7zleUh8DnNcpm9cimvveDS2XTEI2a6g0gc9EE+By/UItoV0i6Z/R7lm
	+GDAAbXusOI75zNeAN4AmnpSebGd3dHrqBe/3VRLTQAWt0mhnyNSWksTiwd0FPCf6ErE
	tSDlqWBbeRECjxuUp4+PUu9JDlhIcGoILpyRQ=
Received: by 10.110.11.1 with SMTP id 1mr1856120tik.2.1213376747148;
	Fri, 13 Jun 2008 10:05:47 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 13 Jun 2008 10:05:47 -0700 (PDT)
Message-ID: <ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>
Date: Sat, 14 Jun 2008 01:05:47 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213372559.29669.14.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<1213372559.29669.14.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Fri, 13 Jun 2008 17:05:53 -0000

On Fri, Jun 13, 2008 at 11:55 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Fri, 2008-06-13 at 17:05 +0800, Bean wrote:
>> Hi,
>>
>> I think we need to disable journal sometimes. Tools like grub-setup
>> and grub-install is run in an active system, that means sectors could
>> easily end up in the journal. However, journal is a temperately
>> buffer, space can be reused after a while. In this case, we should
>> bypass the journal and access the underlying file system directly.
>> Perhaps we can use a variable like no_journal to control the journal
>> support, any suggestions ?
>
> If we are going to hardcode block locations somewhere, hardcoding a
> journal location is a serious bug.  It will be overwritten.
>
> If we are just reading from a live filesystem, there is no 100% correct
> solution, but avoiding the journal seems safer to me.  We load the
> mappings once, but we read from the journal when the need arises.  The
> journal can be overwritten by background activity that the administrator
> doesn't control.  If we ignore the journal, inconsistencies would
> normally arise only if any files used by grub are modified in the
> meantime.  Those should be owned by root, and no reasonable
> administrator would touch them while grub-install is running.
>
> We still want journal support for testing purposes, so perhaps
> grub-fstest should have a switch to use the journal.

Please see if my last patch works. Basically, it use read_hook as an
indicator. If read_hook is not null, which means we need to get a
block location, it use the fs address. If read_hook is null, which
means we don't care about the location, it use the journal address.
This should fit the problem.

btw, the reiserfs driver is a little strange, it don't follow the
normal path of grub_fshelp_read_file, perhaps we just disable the
journal at the moment.

-- 
Bean


