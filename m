Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1egDzb-0001Hf-Un
	for mharc-grub-devel@gnu.org; Mon, 29 Jan 2018 13:17:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59913)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1egDzZ-0001FP-Ob
	for grub-devel@gnu.org; Mon, 29 Jan 2018 13:17:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1egDzW-0001PW-Ha
	for grub-devel@gnu.org; Mon, 29 Jan 2018 13:17:17 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118]:50374)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <steve@einval.com>) id 1egDzW-0001NY-Am
	for grub-devel@gnu.org; Mon, 29 Jan 2018 13:17:14 -0500
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <steve@einval.com>)
	id 1egDzT-0003i0-0D; Mon, 29 Jan 2018 18:17:11 +0000
Received: from steve by tack.local with local (Exim 4.89)
	(envelope-from <steve@einval.com>)
	id 1egDyu-0004Hj-D4; Mon, 29 Jan 2018 18:16:36 +0000
Date: Mon, 29 Jan 2018 18:16:36 +0000
From: Steve McIntyre <steve@einval.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Make grub-install check for errors from efibootmgr
Message-ID: <20180129181626.eaprvd3pfbevjwvq@tack.einval.com>
References: <20180129140454.19096-1-steve@einval.com>
	<20180129175751.GG30244@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180129175751.GG30244@router-fw-old.local.net-space.pl>
X-attached: none
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 93.93.131.118
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Jan 2018 18:17:18 -0000

On Mon, Jan 29, 2018 at 06:57:51PM +0100, Daniel Kiper wrote:
>On Mon, Jan 29, 2018 at 02:04:54PM +0000, Steve McIntyre wrote:
>>
>> diff --git a/grub-core/osdep/unix/platform.c b/grub-core/osdep/unix/platform.c
>> index a3fcfcaca..fdd57a027 100644
>> --- a/grub-core/osdep/unix/platform.c
>> +++ b/grub-core/osdep/unix/platform.c
>> @@ -78,19 +78,20 @@ get_ofpathname (const char *dev)
>>  		   dev);
>>  }
>>
>> -static void
>> +static int
>>  grub_install_remove_efi_entries_by_distributor (const char *efi_distributor)
>>  {
>>    int fd;
>>    pid_t pid = grub_util_exec_pipe ((const char * []){ "efibootmgr", NULL }, &fd);
>>    char *line = NULL;
>>    size_t len = 0;
>> +  int error = 0;
>
>s/error/ret/ or s/error/rc/ or s/error/rv/ here and below please...
>In that order of preference...

ACK.

...

>> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
>> index 5910b0c09..0dba8b67f 100644
>> --- a/include/grub/util/install.h
>> +++ b/include/grub/util/install.h
>> @@ -210,7 +210,7 @@ grub_install_create_envblk_file (const char *name);
>>  const char *
>>  grub_install_get_default_x86_platform (void);
>>
>> -void
>> +int
>>  grub_install_register_efi (grub_device_t efidir_grub_dev,
>>  			   const char *efifile_path,
>>  			   const char *efi_distributor);
>> diff --git a/util/grub-install.c b/util/grub-install.c
>> index 5e4cdfd2b..e783824ba 100644
>> --- a/util/grub-install.c
>> +++ b/util/grub-install.c
>> @@ -1848,9 +1848,13 @@ main (int argc, char *argv[])
>>  	  if (!removable && update_nvram)
>>  	    {
>>  	      /* Try to make this image bootable using the EFI Boot Manager, if available.  */
>> -	      grub_install_register_efi (efidir_grub_dev,
>> +	      int error = 0;
>
>I think that you do not need this initialization.

ACK. Updated patch coming shortly.

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
The two hard things in computing:
 * naming things
 * cache invalidation
 * off-by-one errors                  -- Stig Sandbeck Mathisen


