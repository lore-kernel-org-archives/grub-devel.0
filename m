Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaqgu-0007PZ-Bb
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 15:14:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45815)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaqgs-0007Oi-0D
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:14:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaqgq-0004GV-WF
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:14:41 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:35777)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaqgq-0004GO-KQ
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:14:40 -0500
Received: by mail-wm0-x234.google.com with SMTP id l68so54743037wml.0
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 12:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=Sjkj1bqJCGh26mFUHTiD/XTknl9tamBuskCQkWEXr90=;
	b=L1qQ8ZkECYMJLNLrsFWuQBLejDreH5KYEAtaDI9vwGDMQhvXunCtM9sJxRoXkLnOMG
	LTYKPOzJKuYTMQoRXgWD3JgMX5cSy+pmTTYRdMKfIuVmZhiASi62ojD6IgnPm2q63HRp
	Jya6poSJMquYw5BsKq01kTNGQlBdnVdandRuE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=Sjkj1bqJCGh26mFUHTiD/XTknl9tamBuskCQkWEXr90=;
	b=OmQSvSIYR7gYdOAn5GacGhBAoNKV+28FXy47wYja3hN4yuJrK97V0rQV4I/YtQnr3o
	AoJcsVUHatwkJmjrpJiuHS9G84OqtpJ/7dq1uJSVROZQu1wBEimjF6vW87JwpzS2iy90
	2aaJ62OJUDmJVj8HP9gifMBEl/Ope6a02Moqt3GoVyXQipsgIU1TA/FtDPIIE0c496U+
	+ZG94waqazPNUi/ufRXIO5MptaxsMK/np7bgsSJlKG+YAkfZNMsyXjvng1S+nx/Ek2l+
	PgxgK7FKKpaXE3j8n0MQhXjh4mIxDZJs7khu3SpWJplXFmZLyqnjs/Jp2ytTSQKomyh1
	GQ6g==
X-Gm-Message-State: AD7BkJKiicTHz9v1cHc0PMIfOWJ2b19LDC8PbT9ykLtose46pYeRtWsbEZvlfRMjH7qHGow8
X-Received: by 10.194.71.70 with SMTP id s6mr22088934wju.1.1456863280004;
	Tue, 01 Mar 2016 12:14:40 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	k125sm715550wmb.14.2016.03.01.12.14.38 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 01 Mar 2016 12:14:39 -0800 (PST)
Date: Tue, 1 Mar 2016 20:14:36 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC 1/3] efi: add configuration table search function
Message-ID: <20160301201436.GC2904@bivouac.eciton.net>
References: <1456854103-12095-1-git-send-email-leif.lindholm@linaro.org>
	<1456854103-12095-2-git-send-email-leif.lindholm@linaro.org>
	<56D5F6CD.7070403@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <56D5F6CD.7070403@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Tue, 01 Mar 2016 20:14:43 -0000

On Tue, Mar 01, 2016 at 11:08:45PM +0300, Andrei Borzenkov wrote:
> 01.03.2016 20:41, Leif Lindholm пишет:
> > Several places in the code iterates through the configuration tables
> > presented by the system table.
> > Add new function grub_efi_find_config_table to use for this instead.
> > ---
> >  grub-core/kern/efi/efi.c | 18 ++++++++++++++++++
> >  include/grub/efi/efi.h   |  3 +++
> >  2 files changed, 21 insertions(+)
> > 
> > diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> > index caf9bcc..41686ee 100644
> > --- a/grub-core/kern/efi/efi.c
> > +++ b/grub-core/kern/efi/efi.c
> > @@ -911,3 +911,21 @@ grub_efi_compare_device_paths (const grub_efi_device_path_t *dp1,
> >  
> >    return 0;
> >  }
> > +
> > +/* Return pointer to vendor table identified by guid. */
> > +void *
> > +grub_efi_find_config_table (const grub_efi_guid_t *guid)
> > +{
> > +  grub_efi_uintn_t i;
> > +
> > +  for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
> > +    {
> > +      grub_efi_configuration_table_t *table =
> > +	&grub_efi_system_table->configuration_table[i];
> > +
> > +      if (! grub_memcmp (&table->vendor_guid, guid,
> > +			 sizeof (grub_efi_packed_guid_t)))
> 
> Either both types are exactly the same and one should be dropped or this
> cannot be right. In view of recent discussion about structure member
> alignments I am not sure why grub_efi_packed_guid_t is needed and the
> code already was inconsistent in usage.

Ah, yes, I missed that one on copying from acpi.c.

My view (as can be seen in 3/3) is that the packed version is not
needed/correct.

/
    Leif

> > +	return (void *) table->vendor_table;
> > +    }
> > +  return NULL;
> > +}
> > diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> > index 0e6fd86..65c7f95 100644
> > --- a/include/grub/efi/efi.h
> > +++ b/include/grub/efi/efi.h
> > @@ -77,6 +77,9 @@ int
> >  EXPORT_FUNC (grub_efi_compare_device_paths) (const grub_efi_device_path_t *dp1,
> >  					     const grub_efi_device_path_t *dp2);
> >  
> > +void *
> > +EXPORT_FUNC (grub_efi_find_config_table) (const grub_efi_guid_t *guid);
> > +
> >  extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd, 
> >  						char **device,
> >  						char **path);
> > 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

